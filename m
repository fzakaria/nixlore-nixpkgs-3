From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Sun, 18 Nov 2018 20:38:38 +0000
Message-ID: <48637.c439723884@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-439723884
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and also 2 errors:
> 
> ```
> Error in file "/nix/store/v4wnnj2456ykxf4hcgrq6988d22yf8ac-system-path/share/applications/org.gnome.font-viewer.desktop": "font/ttf" is an invalid MIME type ("font" is an unregistered media type)
> Error in file "/nix/store/v4wnnj2456ykxf4hcgrq6988d22yf8ac-system-path/share/applications/org.gnome.font-viewer.desktop": "font/otf" is an invalid MIME type ("font" is an unregistered media type)
> ```

The `"font/ttf" is an invalid MIME type` errors was a bug in `desktop-file-utils` which has been resolved in #50493.

As for the collision messages, I think it's just being overly verbose?
I think @jtojnar might have noticed this in gnome too, maybe unrelated.

> Except that no new problems.

Nice, but less old ones would be nice :rofl:

I'm currently hoping that the [elementary-greeter rewrite](https://github.com/elementary/greeter/pull/181) to just using gtk+ might squash the greeter issue.
Though it currently doesn't compile (see https://github.com/elementary/greeter/issues/203).
