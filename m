From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus SNMP setup cannot be ported
Date: Mon, 19 Nov 2018 15:13:48 +0000
Message-ID: <50519.c439926540@nixpkgs.nixlore.dev>
In-Reply-To: <50519@nixpkgs.nixlore.dev>
References: <50519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50519#issuecomment-439926540
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In your example, you set source_labels = [];. In the upstream example it is not set at all

I see it configured exactly the same in the upstream landing page, your copy-pasted example, and my example config.

I think for tracking network devices on a linux, you want the node exporter's "netdev" collector and a prometheus query like `rate(node_network_receive_bytes_total[5m])`.
