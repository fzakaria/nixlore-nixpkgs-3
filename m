From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spice-gtk: fix usb redirection
Date: Thu, 15 Mar 2018 15:40:15 +0000
Message-ID: <35214.c373421065@nixpkgs.nixlore.dev>
In-Reply-To: <35214@nixpkgs.nixlore.dev>
References: <35214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35214#issuecomment-373421065
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this approach will work, it does statically give all such users access to all usb devices, whether they are currently in an active session or not - which is fine in a single- or trusted-user environment.

The upstream solution follows a more dynamic approach: it uses `spice-client-glib-usb-acl-helper` (the setuid program), which confirms via polkit that the user has an active session, then adds a device acl entry for that user.

Anyway, you can activate either approach by manual config (yes, this needs documentation). 
But if we do provide a NixOS option for convenience, I  recommend the upstream setuid+pokit solution because it is closer to "least privilege".
