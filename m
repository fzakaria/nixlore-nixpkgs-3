From: "imz" <imz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: escape sequences displayed verbatim in man ("xterm" terminfo is used)
Date: Fri, 24 Apr 2015 11:33:19 +0000
Message-ID: <7269.c95905214@nixpkgs.nixlore.dev>
In-Reply-To: <7269@nixpkgs.nixlore.dev>
References: <7269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7269#issuecomment-95905214
X-GitHub-Login: imz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alanpearce 

Yes, it helped, thanks!

```
   -r or --raw-control-chars
          Causes  "raw" control characters to be displayed.  The default is to display control characters using the caret notation; for example, a control-A (octal 001) is displayed as "^A".  Warning: when the
          -r option is used, less cannot keep track of the actual appearance of the screen (since this depends on how the screen responds to each type of control character).  Thus, various display problems may
          result, such as long lines being split in the wrong place.
```

I'm not sure about exporting it by default. But I definitely need it when running `man`. So perhaps at least `man` should ensure that `less
-r` is used.
