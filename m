From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incompatible chrome and chromedriver
Date: Thu, 26 Nov 2020 15:42:41 +0000
Message-ID: <85629.c734367850@nixpkgs.nixlore.dev>
In-Reply-To: <85629@nixpkgs.nixlore.dev>
References: <85629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85629#issuecomment-734367850
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos @msteen I see that you guys are maintainers for google-chrome package. Can you please let me know what needs to be done to address this issue?

Ideally `chromedriver` would also source `pkgs/applications/networking/browsers/chromium/upstream-info.json` which we use to update Chromium and Google Chrome. However, I just tried to update `chromedriver` to version `87.0.4280.66` (to see if that would work) but that version doesn't seem to be available (yet?):
```
$  nix-prefetch-url -A chromedriver.src
[0.0 MiB DL]
error: unable to download 'https://chromedriver.storage.googleapis.com/87.0.4280.66/chromedriver_linux64.zip': HTTP error 404
```

So unfortunately it doesn't look like we could keep them in sync. But maybe that isn't even required and we only need the latest `chromedriver` release. I'm not familiar with `chromedriver` though.

@cillianderoiste @marsam (`chromedriver` maintainers) do you have any insight how this could be solved? Would the latest `chromedriver` be compatible with Chrome 87.0.4280.66? And is there a feed/URL to get the latest version programmatically?

**Updates:**
- Seems like there are separate ChromeDriver releases for every major Chrome/Chromium version: https://chromedriver.chromium.org/downloads
- Ok, that should work: https://chromedriver.chromium.org/downloads/version-selection
