From: "phryneas" <phryneas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Fri, 18 Jan 2019 08:05:05 +0000
Message-ID: <41189.c455460054@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-455460054
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still a bit messy and will need constant updating, so I'm not sure if it makes sense to add to home-manager.
But you can try to clean it up.

In the meantime, add this to your home.nix:

```
    imports = [
        "${builtins.fetchTarball {
            url = "https://gist.github.com/phryneas/9f2a4f7f10907f02bc36d44c9254ce50/archive/28bd9dcd18ae7280ee3ea40bd3db8a934f5b68a9.tar.gz";
            sha256 = "0gpi682rj8r6a5dqsqa9gnxawkzj5xfwm3find5x17mlb53w79cf";
        }}/home-manager-module.nix"
    ];

    services.vsliveshare = {
        enable = true;
        enableWritableWorkaround = true;
        enableDiagnosticsWorkaround = true; 
    };
```
