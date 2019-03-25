From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Mon, 25 Mar 2019 01:11:30 +0000
Message-ID: <57027.c476022437@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-476022437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the librsvg code, the relevant parts were ported to Rust and slightly improved (added reuse) but they look similar enough – neither seems to handle content type:

https://github.com/GNOME/librsvg/blob/2.45.5/rsvg_internals/src/xml.rs#L422
https://github.com/GNOME/librsvg/blob/2.45.5/rsvg_internals/src/xml.rs#L474
https://github.com/GNOME/librsvg/blob/2.45.5/rsvg_internals/src/io.rs#L78-L96


https://github.com/GNOME/librsvg/blob/2.44.12/librsvg/rsvg-load.c#L573
https://github.com/GNOME/librsvg/blob/2.44.12/librsvg/rsvg-handle.c#L1799
https://github.com/GNOME/librsvg/blob/2.44.12/librsvg/rsvg-io.c#L211
