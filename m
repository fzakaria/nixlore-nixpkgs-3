From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixOS module for spice-gtk usb redirection
Date: Fri, 27 Apr 2018 20:27:09 +0000
Message-ID: <39618.c385085057@nixpkgs.nixlore.dev>
In-Reply-To: <39618@nixpkgs.nixlore.dev>
References: <39618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39618#issuecomment-385085057
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I remember correctly, in `spice-gtk` they have a helper program that needs to run setuid root to set device ACLs but internally uses polkit to authenticate the user's access to the usb devices. Last time I tried, both a  setuid wrapper and the polkit action were needed for this to work. And I believe upstream docs mention that somewhere. Don't really understand why they do this...

But I'll try again without wrapper when implementing the module.
