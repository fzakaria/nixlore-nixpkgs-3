From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.nameservers input incorrectly processed when 127.0.0.1 is one of the nameservers
Date: Thu, 27 Nov 2014 00:07:28 +0000
Message-ID: <4376.c64728684@nixpkgs.nixlore.dev>
In-Reply-To: <4376@nixpkgs.nixlore.dev>
References: <4376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4376#issuecomment-64728684
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supposedly this is working as intended in resolvconf as it expects the nameserver at 127.0.0.1 to handle recursing to other servers. It makes sense because we take advantage of this behavior when using local resolvers, since we always want client applications to hit the local nameserver.
