From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] linux: translate kernel config to structured config
Date: Tue, 29 May 2018 10:45:23 +0000
Message-ID: <12158.c392733580@nixpkgs.nixlore.dev>
In-Reply-To: <12158@nixpkgs.nixlore.dev>
References: <12158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12158#issuecomment-392733580
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the flip side, I want to be able to override y and m with n.

Graham

> On May 29, 2018, at 5:01 AM, Matthieu Coudron <notifications@github.com> wrote:
>
> While looking at #41103, I am not fond of the "features" system which seems like an unnecessary abstraction as people/systems fiddling with the kernel will be very specific IMO.
>
> Some questions on how to fit this with the current system:
>
> how to merge with an extraConfig ? there should be some rules like yes wins over no
> right now when a setting is set to "m" or "y" it is not overriden by preferBuiltin or autoModules. I would like to have the possibility to ultimately build every ("y" or "m") , i.e., override the "y" as "m"
> I might tackle this since kernel building is still a lot of pain, I've started annotating packages I use with some of their required kernel config (bcc/mininet/openvswitch...)
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
