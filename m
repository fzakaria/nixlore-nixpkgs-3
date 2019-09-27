From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Updated Realtek wifi codes (rtlwifi_new-extended)
Date: Fri, 27 Sep 2019 11:09:57 +0000
Message-ID: <65435.c535896271@nixpkgs.nixlore.dev>
In-Reply-To: <65435@nixpkgs.nixlore.dev>
References: <65435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65435#issuecomment-535896271
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(linuxPackages.rtlwifi_new.overrideAttrs (oldAttrs: rec {
      src = fetchFromGitHub {
    owner = "lwfinger";
    repo = "rtlwifi_new";
    rev = "83fc4fc1245e672e9dc9240c668175ae09b753d5";
    sha256 = "09pnv2scamlnb80kpj4kfizhb18fs4gp58ld4pxy0png7fcwssvz";
  };
    }))
```

I tried to override src attribute to point to a commit in extended branch. I can see it build the driver I want in logs, but the build outputs don't get copied to kernel module dir.
