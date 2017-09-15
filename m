From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix coturn to also come properly up if dhcpcd is used.
Date: Fri, 15 Sep 2017 15:51:17 +0000
Message-ID: <29415.r63085754@nixpkgs.nixlore.dev>
In-Reply-To: <29415@nixpkgs.nixlore.dev>
References: <29415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29415#pullrequestreview-63085754
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It's better to use the `network-online.target` instead. `dhcpcd.service`, if enabled, will be wanted by `network-online.target`.
