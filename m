From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 47.0.2526.106 - > 48.0.2564.97 (security fixes)
Date: Sun, 31 Jan 2016 10:56:10 +0000
Message-ID: <12692.c177465017@nixpkgs.nixlore.dev>
In-Reply-To: <12692@nixpkgs.nixlore.dev>
References: <12692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12692#issuecomment-177465017
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to change the way chromiumDev works. chromiumDev should be a fetchfromgit and attempt to build the world target instead of downloading a deb and patching in the plugins.
There is so much churn going on at chromium that I would expect google to periodically delete dev builds of chrome anyway.
