From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ppp is at v2.4.8
Date: Mon, 09 Mar 2020 16:54:00 +0000
Message-ID: <81598.c596649167@nixpkgs.nixlore.dev>
In-Reply-To: <81598@nixpkgs.nixlore.dev>
References: <81598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81598#issuecomment-596649167
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to skip v2.4.8 and package the latest master: Even 2.4.8 is still vulnerable for a buffer overflow, resulting in arbitrary code execution!

See https://www.kb.cert.org/vuls/id/782301/

So this also needs a security flag and a backport to 19.09 and 20.03
/cc @worldofpeace
