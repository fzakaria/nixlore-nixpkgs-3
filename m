From: "sivertb" <sivertb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: Support building with NaCl
Date: Thu, 31 Mar 2016 17:59:00 +0000
Message-ID: <8560.c204055119@nixpkgs.nixlore.dev>
In-Reply-To: <8560@nixpkgs.nixlore.dev>
References: <8560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8560#issuecomment-204055119
X-GitHub-Login: sivertb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell it's not possible to split out NaCl as a separate component. We can't just combine the NaCl runtime with a chromium binary built without NaCl and expect it to work. If you have a look at e.g. `chrome/chrome_browser.gypi` in the chromium source you'll see that it includes some extra code if NaCl is enabled. The same goes for several of the other gypi files for components that end up in the chromium binary.
