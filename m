From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cloud-init: 0.7.6 -> 0.7.9 + module improvements
Date: Tue, 28 Feb 2017 20:59:34 +0000
Message-ID: <23024.c283158540@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024#issuecomment-283158540
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example code I based this PR on had a ``network-online.target`` dependency, that's why I added the service dependency. But you are right, this is unnecessary as cloud-init will just retry. The ``networkd`` dependency was just to work around the (now fixed) bug mentioned by @fpletz . I will remove the ``networkd`` dependency and change the service dependency from ``network-online.target`` to ``network.target`` tomorrow.
