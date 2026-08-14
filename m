From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Find a solution to distribute `mongodb` despite its license restrictions
Date: Fri, 14 Aug 2026 18:29:14 +0000
Message-ID: <83433.c5296810179@nixpkgs.nixlore.dev>
In-Reply-To: <83433@nixpkgs.nixlore.dev>
References: <83433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83433#issuecomment-5296810179
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is the SSPL considered unfree?
>
> [It's the AGPL with one extra/modified term](https://webassets.mongodb.com/_com_assets/legal/SSPL-compared-to-AGPL.pdf) which forces a hoster of the licensed software to make their modifications available.

I was just looking into this license and it sounds like scope of what needs to be made source-available is much larger than what the GPL/AGPL require.

Specifically, it sounds like you would also need to publish the source of your NixOS config (not just modifications to `mongodb-ce`). Also, you couldn't have any proprietary software be involved in hosting the service (eg. a proprietary load balancer, backup tool...):

> “Service Source Code” means the Corresponding Source for the Program or the modified version, and the Corresponding Source for all programs that you use to make the Program or modified version available as a service, including, without limitation, management software, user interfaces, application program interfaces, automation software, monitoring software, backup software, storage software and hosting software, all such that a user could run an instance of the service using the Service Source Code you make available.

I was also thinking it was weird this was marked as "unfree" until I realized that (but I'm not a lawyer so 🤷‍♀️).
