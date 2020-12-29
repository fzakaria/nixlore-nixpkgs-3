From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocrfeeder: init at 0.8.3
Date: Tue, 29 Dec 2020 21:37:14 +0000
Message-ID: <84939.r559711390@nixpkgs.nixlore.dev>
In-Reply-To: <84939@nixpkgs.nixlore.dev>
References: <84939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84939#pullrequestreview-559711390
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Most @jtojnar comments are fixed, and the packages builds and runs (didn't test if it works though, since I don't have a scanner with me).

There is some warnings in `orcfeeder-cli` though:

```
/nix/store/vr7slhwvp7xwwn2893fif8zx2splq156-ocrfeeder-0.8.3/lib/python3.8/site-packages/ocrfeeder/util/lib.py:25: PyGIWarning: Gtk was imported without specifying a version first. Use gi.require_version('Gtk', '3.0') before import to ensure that the right version gets loaded.
  from gi.repository import Gtk
Usage: .ocrfeeder-cli-wrapped -i IMAGE1 [-i IMAGE2, ...] -o FILE

.ocrfeeder-cli-wrapped: error: Please specify the images to be recognized.
```

I don't think those warnings are blocking, and they mostly depends of upstream fixes anyway so approved.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
