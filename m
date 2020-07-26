From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Puppeteer headless test have slightly different result depending on how nixos kvm test is triggered.
Date: Sun, 26 Jul 2020 07:32:37 +0000
Message-ID: <71181.c663951721@nixpkgs.nixlore.dev>
In-Reply-To: <71181@nixpkgs.nixlore.dev>
References: <71181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71181#issuecomment-663951721
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In retrospect, this might have been badly written test on my side. Puppeteer is an async JS API, and flakes can surface oddly. Generic Puppeteer tips:
- Make sure you don't miss an `await` on some of the methods.
- Disable or otherwise wait for animations in transitions. An element is often already "visible" when its opacity is still zero, so Puppeteer would start filling input fields. But then after the true fade-in, events might move focus around, disrupting the inputs.
- Run in slowMo mode, take screenshots, or run in headed (headless=false) mode to spot what's odd.
