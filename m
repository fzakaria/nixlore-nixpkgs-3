From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 27 Mar 2020 18:04:10 +0000
Message-ID: <82939.c605172633@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-605172633
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up doing the plugin support similarly as it was before because the plugin directory needs to be set by environment variables and this needs to be set by wrapping the executables that use the library, the library cannot be wrapped.

With these fixup commits, openh264 plugin should be enabled for Linphone. However, I'm not sure how this should affect anything.. Video codecs in preferences still look as follows:

![image](https://user-images.githubusercontent.com/2195834/77785839-73800900-7065-11ea-8f0d-73c4586cdfb6.png)

H264 is disabled. If I try to enable it, I get pop up asking: "Do you want to download H264 (Provided by CISCO SYSTEM,INC)?" So, I'm not sure if that mediastreamer plugin is even supposed to enable H264 for Linphone or is some other package by Cisco needed anyway.. But then, what is the purpose of the plugin...??
