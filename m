From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vivaldi widevine outdated and/or broken
Date: Fri, 13 Mar 2020 14:03:55 +0000
Message-ID: <82469.c598735544@nixpkgs.nixlore.dev>
In-Reply-To: <82469@nixpkgs.nixlore.dev>
References: <82469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82469#issuecomment-598735544
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible I missed some commits when asking for backports? I seem to find widevine in `vivaldi://components`, though I am running the latest snapshot.

While I believe `$out/opt/google/chrome/WidevineCdm` would work, it's because it's the fallback path from Vivaldi to detect the Chrome installation of widevine. Vivaldi's actually uses `ln -fs /opt/google/chrome/WidevineCdm "$VIVALDI_INSTALL_DIR/WidevineCdm"` in it's `update-widevine` script.

```
Widevine Content Decryption Module - Version: 4.10.1582.1
Status - Up-to-date
```

Anyway, I suggest you open a PR while waiting to see how much people are affected by this.
