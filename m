From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 2.4.15 -> 3.1-1
Date: Sun, 29 Apr 2018 13:56:19 +0000
Message-ID: <39616.c385253246@nixpkgs.nixlore.dev>
In-Reply-To: <39616@nixpkgs.nixlore.dev>
References: <39616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39616#issuecomment-385253246
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing, just as I wanted to try to update gnucash, I realise someone's already done it, thanks @mnacamura .

I tried building it, it only works if I add `gettext` to the `buildInputs`, otherwise it fails with the error
```
  CMake Error at CMakeLists.txt:262 (message):
    Note the build can be configured with an older version of gettext by
    setting ALLOW_OLD_GETTEXT=ON but then some files will not be translated:
            - gnucash.desktop (requires at least gettext 0.19)
            - gnucash.appdata.xml (requires at least gettext 0.19.6)
  -- Configuring incomplete, errors occurred!
```
