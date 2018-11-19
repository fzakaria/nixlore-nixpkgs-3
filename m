From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus SNMP setup cannot be ported
Date: Mon, 19 Nov 2018 10:04:10 +0000
Message-ID: <50519.c439837928@nixpkgs.nixlore.dev>
In-Reply-To: <50519@nixpkgs.nixlore.dev>
References: <50519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50519#issuecomment-439837928
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash In your example, you set `source_labels = [];`. In the upstream example it is *not* set at all. That's a deviation from upstream. 

Now, I do believe that it might work if one actually has an SNMP implementation, but I wanted to use Prometheus to keep track of bandwidth throughput/second over time (to compute max, average, etc.). 

So, there are two issues. One of the is the small deviation from upstream in the module configuration. The other is how to get an SNMP implementation on my NixOS system (or otherwise some method to accomplish the goal described earlier (I don't care about SNMP)).
