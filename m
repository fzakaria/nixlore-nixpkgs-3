From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Automate_the_=E2=80=9CTechnical_details=E2=80=9D_section_of_the?= =?utf-8?q?_issue_template?=
Date: Fri, 29 Sep 2017 16:06:50 +0000
Message-ID: <29932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29932
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking the “Technical details” section could perhaps be made a bit simpler, like:

> ## Technical details
>
> Run `curl https://nixos.org/nix/system-info | sh ` and replace this with the output from that command.

where `system-info` is something like:
```sh
#!/bin/sh

SYSTEM_VERSION=$(nixos-version \
	      || lsb_release -a \
              || echo "$(sw_vers -productName) $(sw_vers -productVersion) $(sw_vers -buildVersion)")

echo "* System: $SYSTEM_VERSION"
echo "* Nix version: $(nix-env --version)"
echo "* Nixpkgs version: $(nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion)"
echo "* Sandboxing enabled: $(grep build-use-sandbox /etc/nix/nix.conf | awk '{ print $3 }')"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29932
