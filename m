From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dropbox-cli: No module named 'gi'
Date: Thu, 02 May 2019 11:05:38 +0000
Message-ID: <60714.c488632534@nixpkgs.nixlore.dev>
In-Reply-To: <60714@nixpkgs.nixlore.dev>
References: <60714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60714#issuecomment-488632534
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```python
def load_serialized_images():
    global box_logo_pixbuf, window_icon
    import gi
    gi.require_version('GdkPixbuf', '2.0')
    from gi.repository import GdkPixbuf
    box_logo_pixbuf = "too-lazy-to-fix"
    window_icon = "too-lazy-to-fix"
```

looks like an intentional bug in the program. Try running `dropbox` without `DISPLAY` variable in the environment to trigger the alternative branch.
