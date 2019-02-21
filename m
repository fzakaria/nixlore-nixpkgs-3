From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Prometheus 2 service in parallel with 1.x version
Date: Thu, 21 Feb 2019 17:07:56 +0000
Message-ID: <49802.c466082379@nixpkgs.nixlore.dev>
In-Reply-To: <49802@nixpkgs.nixlore.dev>
References: <49802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49802#issuecomment-466082379
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azazel75 why did you also make 2 services for each of the exporters? They look to be the exact same services but configured to be under `services.prometheus.exportes` and `services.prometheus2.exportes`. Just because I switch to running both prometheus 1 & 2 I would not need to run e.g. both `services.prometheus.exportes.node` and `services.prometheus2.exportes.node` so why have them as separate services?
