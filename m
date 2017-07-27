From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python keyring library fails to build on Darwin
Date: Thu, 27 Jul 2017 09:58:10 +0000
Message-ID: <27681.c318316885@nixpkgs.nixlore.dev>
In-Reply-To: <27681@nixpkgs.nixlore.dev>
References: <27681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27681#issuecomment-318316885
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
            # This two-step process is a stop-gap measure until a ctypes
            # implementation can be created. Fall back to the
            # command-line version when the username/service/password
            # strings contain characters (escapes, newlines, etc.) that
            # the interactive security session can't handle.
```
This fails, so likely the command-line tool cannot be accessed. What tool is needed on Darwin for this? That tool should be added to `checkInputs` for Darwin.
