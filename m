From: "timhae" <timhae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aria2-next: init at 3.1.5
Date: Sat, 07 Nov 2026 10:24:12 +0000
Message-ID: <548401.rc4501297772@nixpkgs.nixlore.dev>
In-Reply-To: <548401.patch.1bd3de6a4e72@nixpkgs.nixlore.dev>
References: <548401@nixpkgs.nixlore.dev> <548401.patch.1bd3de6a4e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548401#discussion_r4501297772
X-GitHub-Login: timhae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107102412.7B3E-q8p16Zv0VbjrqxKw2n6tHMGtIurS-oBjO2g79s@z>

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix

```suggestion
        ExecStart = "${lib.getExe cfg.package} --conf-path=${cfg.settings.conf-path}";
```
if you want your package option to take any effect, probably also needs something to set the exe in the package
