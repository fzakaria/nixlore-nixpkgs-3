From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: init at 8.8.1
Date: Thu, 06 Jun 2019 11:38:41 +0000
Message-ID: <62509.c499459245@nixpkgs.nixlore.dev>
In-Reply-To: <62509@nixpkgs.nixlore.dev>
References: <62509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62509#issuecomment-499459245
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you give a short list of examples for some tests that work out-of-the-box with that derivation?

First it's helpful to setup batch mode, so you don't have to give names to every single run.

https://dustymabe.com/2012/12/30/running-benchmarks-with-the-phoronix-test-suite/

Then just try some tests:

`phoronix-test-suite batch-benchmark pts/iozone pts/compress-7zip`

You find all tests with: `phoronix-test-suite list-available-tests `

They are downloaded and compiled by gcc. Some need extra dependencies, some don't run.

Maybe a FHS environment would help here.

I'm not sure if we should include gcc or document the usage using nix-shell, so you can use different gcc versions and dependencies.

phoronix-test-suite want's to download dependencies itself using the systems package manager like apt. Maybe we can integrate nix shell later. (it's all PHP)
