From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] https-dns-proxy: init at unstable-20200419
Date: Mon, 02 Mar 2020 13:54:18 +0000
Message-ID: <81365.c593413145@nixpkgs.nixlore.dev>
In-Reply-To: <81365@nixpkgs.nixlore.dev>
References: <81365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81365#issuecomment-593413145
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, this PR uses Cloudflare's `1.1.1.1` for determining DoH provider's IP address, and it returns `104.16.248.249` and then `104.16.249.249`; so a "bad" IP is used.

CloudFlare rotates the records randomly on each reply, precisely because some dumb clients always use the first one (even though they shouldn't act that way).  We actually discussed this with them.
