From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 17:05:13 +0000
Message-ID: <50891.c651924473@nixpkgs.nixlore.dev>
In-Reply-To: <50891@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#issuecomment-651924473
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could greatly simplify the approach without sacrificing functionality. Internally, the tinydns."xxx".data option is now a list of attribute sets.

The verbatim data record type, which contains opaque server-specific data:

    { type = "DATA"; data = "arbitrary verbatim output data"; }
Any other record type:

    { type = "record type"; ttl = "..."; ts = timestamp; location = split-horizon; <other record-specific attributes> };
e.g.

    { type = "TXT"; service = "_foo.service.domain"; txt = "text record content"; ttl = ""; ts = ""; location = ""; }

Records can be specified as strings (become DATA), lists with the record type as the first element (terse, by-order-of-arguments specification), or as attribute sets:

    services.tinydns."0.0.0.0".data = [
    ''
      =a.b.c.d:10.0.0.1
      +e.b.c.d:10.0.0.1''
    [ "TXT" "_kerberos.b.c.d" "B.C.D" ]
    { type = "SRV"; service = "_printers.b.c.d."; priority = 10; weight = 10; port = 631; target = "e.b.c.d."; }

Things, I'd like to point out:
- The terse by-order-of-arguments format is still somewhat specific to tinydns. The last three elements of the list always denote ttl, ts and location. But this is not a global definition, other DNS servers could specify a different order of arguments.
- The internal value of `data` is exclusively a list of attribute sets. So this should be easily convertible to arbitrary zone formats. (Except for DATA records, that obviously are server-specific).
- The internal structure of the record attribute set should be agreed upon but is easily extensible, as each DNS server only draws from the attributes it knows about. Maybe this could be a good basis for a generic DNS data format.
- Conversion of the internal `data` value to the output format is now done completely inside the module. There is no need for a library anymore.
