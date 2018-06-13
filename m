From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add static output
Date: Wed, 13 Jun 2018 16:15:14 +0000
Message-ID: <41915.c396997342@nixpkgs.nixlore.dev>
In-Reply-To: <41915@nixpkgs.nixlore.dev>
References: <41915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41915#issuecomment-396997342
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This causes a large number of rebuilds, but it does not make any functional changes, so I think it's ok for master.

The purpose of staging is to accumulate mass rebuilds, not to delay risky changes. Otherwise new pull requests can not be tested while master is being rebuilt, and it takes longer to notice any breakages on https://hydra.nixos.org/jobset/nixpkgs/trunk. I have reverted this on master in ea69fba953841a94d15339cae32604cece655b54 and applied to staging in 819f47bb36a9fbfa833abf323b1021d36cc60030.
