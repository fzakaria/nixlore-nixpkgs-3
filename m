From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.24 build failure: /bin/sh: bad interpreter: No such file or directory -- missing build-sandbox-paths glibc in the build chroot
Date: Sun, 28 Aug 2016 15:49:40 +0000
Message-ID: <18015.c242981891@nixpkgs.nixlore.dev>
In-Reply-To: <18015@nixpkgs.nixlore.dev>
References: <18015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18015#issuecomment-242981891
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to the amazingly clever analysis by @cleverca22 the problem was isolated:
```
18:37 <clever> deepfire: oh wait, i think i just had an idea as to the entire
               problem
18:38 <clever> deepfire: bingo
18:38 <deepfire> clever, ?!?! : -)
18:38 <clever> deepfire: http://pastebin.com/dRhpKpZ2 notice how $out matches
               between the glibc its building, and the glibc sh depends on?
18:39 <clever> deepfire: is that the same --tree your nix.conf bash shows?
18:41 <deepfire> clever, http://lpaste.net/181055
18:41 <deepfire> clever: I fail to interpret this, to be perfectly honest : -)
18:41 <deepfire> the semantics of --tree elude me..
18:42 <deepfire> a self-referential glibc?
18:42 *** newhoggy QUIT Ping timeout: 276 seconds
18:42 <clever> yeah, it depends on itself
18:42 <clever> so this explains everything
18:42 <clever> your attempting to build the glibc that /bin/sh uses
18:43 <clever> it cant bind-mount that glibc, because the directory is about to
               be created
18:43 *** xelxebar QUIT Ping timeout: 249 seconds
18:43 <deepfire> that's not me! that's nixos-rebuild switch! : -)
18:43 <clever> but this also brings up a question
18:43 <clever> does /nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24
               exist on the host?
18:44 <deepfire> it does
18:44 <clever> i think i know the problem now
18:44 <clever> oh
18:44 <clever> it already has $out, so nix.conf is valid
18:44 <clever> but its missing $dev
18:44 <clever> so it has to rebuild all 5 outputs
18:44 <clever> and $out cant exist in the chroot while doing that
18:45 <clever> you GC'd part of glibc, and you have no binary cache to fill in
               it
18:45 <deepfire> wow
18:45 <deepfire> that's pretty.. amazing
18:45 <deepfire> : -)
18:45 <clever> yeah
18:46 <clever> this also shows, the problem only happens if your building the
               exact same glibc that /bin/sh depends on
18:46 <clever> so if you update (or downgrade) nixpkgs some, it will fix itself
18:46 <deepfire> clever: that's very consistent with what I saw before
18:46 <deepfire> I've already had this problem
18:46 <deepfire> ..and it went away by itself
18:47 *** kapral QUIT Quit: kapral
18:47 <deepfire> ..only to reoccur once to-from glibc versions re-converged
18:47 <clever> building path(s)
               ‘/nix/store/qk3rg7ny30shbx7y3y442j0mq43ax6cf-glibc-2.24-static’,
               ‘/nix/store/v
18:47 <clever> h1an9an8chfbld1b6r0xcwi9wl6p7j7-glibc-2.24-debug’
18:47 <clever> it also explains this msg more
18:48 <clever> you already had out, bin, and dev
18:48 <clever> but you were missing static and debug
```
