From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/https-dns-proxy: system level support for DNS over HTTPS
Date: Tue, 06 Apr 2021 13:30:47 +0000
Message-ID: <85599.c814121534@nixpkgs.nixlore.dev>
In-Reply-To: <85599@nixpkgs.nixlore.dev>
References: <85599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85599#issuecomment-814121534
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you could configure some resolver service to serve DoH (only, e.g. `services.kresd.listenDoH`) and add some static hints to get content you can query, then add this proxy on top of it and try resolving the content through the proxy.  EDIT: not sure how much it will guard against issues breaking real-life usage though.
