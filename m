From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing a lot of translation in plasma5-based system.
Date: Sun, 08 Apr 2018 21:19:40 +0000
Message-ID: <37741.c379583484@nixpkgs.nixlore.dev>
In-Reply-To: <37741@nixpkgs.nixlore.dev>
References: <37741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37741#issuecomment-379583484
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how QT handles translations but you can try adding something like the following to SSDM package expression:

```
  postFixup = ''
    wrapProgram "$out/bin/sddm" \
      --prefix XDG_DATA_DIRS : "$out/share"
  '';
```

You will also need `makeWrapper` in `nativeBuildInputs`.
