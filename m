From: "c0c0n3" <c0c0n3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 17.03: infinite recursion with dynamic mount points.
Date: Sat, 08 Apr 2017 17:13:14 +0000
Message-ID: <24570.c292732014@nixpkgs.nixlore.dev>
In-Reply-To: <24570@nixpkgs.nixlore.dev>
References: <24570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24570#issuecomment-292732014
X-GitHub-Login: c0c0n3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edanaher: wow, thanks for debugging this, awesome work! my problem tho is that I also need to compute sillyb's `uid` and `gid`, cos I want to be able to add mount point options e.g.

    fileSystems = let
      uid = config.users.users.sillyb.uid;
      mount = d: {
        "home/sillyb" = {
          fsType = "vboxsf";
          device = "${d}";
          options = [ "rw" "uid=${uid}" "umask=0022" ];      
        };
      };
    in
      foldl (ms: d: ms // (mount d)) {} dirNames;
    
but trying to access the `uid` prop will cause an infinite loop too, I'd guess for the same reason you pointed out---i.e. the dependency on all of `config.users.users`. So, yah, for the time being I'm hardcoding home directory, uid, and gid. Hope some of you guys can figure out the riddle and concoct a fix! Thanks again for all the work you've done up until now though!
