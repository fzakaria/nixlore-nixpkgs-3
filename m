From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hachoir: init at 3.1.1
Date: Tue, 23 Jun 2020 12:05:30 +0000
Message-ID: <70354.c648102504@nixpkgs.nixlore.dev>
In-Reply-To: <70354@nixpkgs.nixlore.dev>
References: <70354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70354#issuecomment-648102504
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a way of excluding some dependencies without breaking parts of the library and some user-facing scripts. You can still override the package options if you want to use hachoir in a headless scenario.

```
self: super:
{
  hachoir-headless = super.hachoir.override {
    urwidSupport = false;
    wxPythonSupport = false;
    gtkSupport = false;
    qtSupport = false;
  };
}
```

This will result in parts of the package being broken, though.
