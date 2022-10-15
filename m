From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/skel is not being used for createHome
Date: Sat, 15 Oct 2022 06:59:04 +0000
Message-ID: <33586.c1279678932@nixpkgs.nixlore.dev>
In-Reply-To: <33586@nixpkgs.nixlore.dev>
References: <33586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33586#issuecomment-1279678932
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were 2 attempts at solving this:

https://github.com/NixOS/nixpkgs/pull/41858
https://github.com/NixOS/nixpkgs/pull/78648

Both of them rejected. The rationale seems to be that this results in imperative behaviour. Defining the user in configuration will only apply the home directory contents when the user is created and not when the nixos configuration is changed.

I personally think it makes sense that there is a initialHomeContents option if we have imperative options like initialPassword. I do think all initial options are less than ideal, but there is no practical alternative at this time.

The better alternative is using home-manager. Personally I find it still complex to introduce home-manager into NixOS configuration. As it isn't a regular NixOS option, isn't documented clearly and still doesn't feel integrated into the NixOS ecosystem.

I think effort should go toward integrating home-manager. Making it just as easy to use home-manager as any other option in NixOS. But that is a far larger issue than this one.

Since this issue still doesn't have a satisfactory solution, I'll keep it open.
