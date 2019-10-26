From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pycurl tests fail on one machine but work on another
Date: Sat, 26 Oct 2019 15:30:43 +0000
Message-ID: <55945.c546612758@nixpkgs.nixlore.dev>
In-Reply-To: <55945@nixpkgs.nixlore.dev>
References: <55945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55945#issuecomment-546612758
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those who are in the same situation as I am, where this (sort of) failure is blocking a system rebuild, this workaround in your `configuration.nix` will disable the install checks:

```nix
{
    nixpkgs.overlays = [
        (self: super: {
            python3 = super.python3.override {
                packageOverrides = python-self: python-super: {
                    pycurl = python-super.pycurl.overrideAttrs (oldAttrs: {
                        doInstallCheck = false;
                    });
                };
            };
        })
    ];
}
