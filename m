From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Home-assistant package integration test failure
Date: Tue, 31 Mar 2020 12:33:16 +0000
Message-ID: <82441.c606598169@nixpkgs.nixlore.dev>
In-Reply-To: <82441@nixpkgs.nixlore.dev>
References: <82441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82441#issuecomment-606598169
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [the YAML spec](https://yaml.org/spec/1.2/spec.html#id2765608):

> #### 3.2.2.1. Keys Order
> In the representation model, mapping keys do not have an order. To serialize a mapping, it is necessary to impose an ordering on its keys. This order is a serialization detail and should not be used when composing the representation graph (and hence for the preservation of application data). In every case where node order is significant, a sequence must be used. For example, an ordered mapping can be represented as a sequence of mappings, where each mapping is a single key: value pair. YAML provides convenient compact notation for this case. 

So this is a problem with home-assistant not being compliant with the YAML spec. This should ideally be fixed upstream.
