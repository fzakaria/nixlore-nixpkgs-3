From: "JojOatXGME" <JojOatXGME@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add IP address calculation function
Date: Sun, 02 May 2021 23:57:51 +0000
Message-ID: <36299.c830929326@nixpkgs.nixlore.dev>
In-Reply-To: <36299@nixpkgs.nixlore.dev>
References: <36299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36299#issuecomment-830929326
X-GitHub-Login: JojOatXGME
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also find it useful. In my case, I had a netmask (`255.255.240`) within a JSON file and wanted to use it for [`prefixLength`](https://nixos.org/manual/nixos/stable/options.html#opt-networking.interfaces._name_.ipv4.addresses._.prefixLength). I created such function for myself right now. I also created a function to normalize the representation of IPv6 addresses, so I can compare them. (I did not follow [RFC 5952](https://tools.ietf.org/html/rfc5952) to keep the implementation as simple as possible.) Since these functions are already kind of complicated to implement, it would be nice to have them within the library.
