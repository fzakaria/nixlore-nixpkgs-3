From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-wireguard-exporter: 2.0.1 -> 3.0.0
Date: Sun, 21 Jul 2019 19:42:49 +0000
Message-ID: <65225.c513582020@nixpkgs.nixlore.dev>
In-Reply-To: <65225@nixpkgs.nixlore.dev>
References: <65225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65225#issuecomment-513582020
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After having a short chat with @WilliButz we both agreed that the tests broke most likely because of some timing issues. I ensured that the test retries the curl call and that the exporter is started after the wireguard unit.

@GrahamcOfBorg test prometheus-exporters.wireguard
