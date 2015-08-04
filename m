From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium doesn't see WideVine component needed by Netflix, even if enabled
Date: Tue, 04 Aug 2015 22:33:02 +0000
Message-ID: <8479.c127780526@nixpkgs.nixlore.dev>
In-Reply-To: <8479@nixpkgs.nixlore.dev>
References: <8479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8479#issuecomment-127780526
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this compiling already and can confirm the same as @benley.  It shows up in chrome://plugins.  Interestingly, I get a different error before when I try to play a video in Netflix.  As shown in my screenshot above, I had `Error code: M7357-1003`.  Now I get `Error Code: M7357-1269`.

Looking around on Netflix's help page, I found this, which of course, only had instructions for Mac and Windows:

https://help.netflix.com/article/en/node/25703

But the interesting thing is that it seems like something should be showing up in `chrome://components` named `WidevineCdm` as well as the `Widevine Content Decryption Module` that shows up in `chrome://plugins`.

So something else needs to be done for the component to show up.  What, I'm not sure.

I'm not sure if this is related, but I saw this in the Console when I opened the developer tools:

> requestMediaKeySystemAccess() is deprecated on insecure origins in the specification. Support  will be removed in the future. You should consider switching your application to a secure origin, such as HTTPS. See https://goo.gl/rStTGz for more details.
