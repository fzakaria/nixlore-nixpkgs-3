From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add services.jenkins.jobBuilder option
Date: Thu, 22 Oct 2015 20:40:29 +0000
Message-ID: <10551.c150350014@nixpkgs.nixlore.dev>
In-Reply-To: <10551@nixpkgs.nixlore.dev>
References: <10551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10551#issuecomment-150350014
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested builtins.toJSON, it works fine:

```
        jsonJobs = builtins.toJSON [
          { job = {
              name = "nix-test1";
              builders = [
                { shell = "echo 'Hello world 1!'"; }
              ];
            };
          }
        ];
```

I agree it's not as clean to use YAML and JSON instead of Nix, when already in a Nix file, but I think I still prefer it, because then users can lookup the official documentation and not having to deal with nix, unless they want. It isn't difficult to add that builtins.toJSON for those who know nix.
