From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Sun, 02 Jun 2019 11:26:44 +0000
Message-ID: <62175.c498022480@nixpkgs.nixlore.dev>
In-Reply-To: <62175@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#issuecomment-498022480
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FPtje Thanks for posting this. I'll admit I'm a bit shocked someone is using this subservice so extensively. I'm glad NixOS has been providing value for you.

Regarding multiple sites I'm personally of the opinion NixOS is probably better off using containers to host multiple versions of a service instead of baking that ability right into the module. If you look over many of the web modules we have  in NixOS you will notice the majority only let you create a single copy of the site.

Have you ever used NixOS containers before? Would that be an option for you? It's very important to me that we provide a reasonable transition to users of existing functionality but this change is important because `extraSubservices` is very old and out dated.
