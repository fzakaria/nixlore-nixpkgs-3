From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay module: init
Date: Tue, 03 Sep 2019 07:04:46 +0000
Message-ID: <67972.c527332783@nixpkgs.nixlore.dev>
In-Reply-To: <67972@nixpkgs.nixlore.dev>
References: <67972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67972#issuecomment-527332783
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are useful for `certFile` actually, in my configuration I have ACME-provided certificates which are readable by group `ssl` and syncplay is ran from this group. Sadly syncplay doesn't support dropping privileges, and of course I didn't want to allocate a dedicated system user for it.

On September 3, 2019 2:02:49 AM GMT+03:00, Silvan Mosberger <notifications@github.com> wrote:
>Infinisil commented on this pull request.
>
>
>
>> +        default = null;
>+        description = ''
>+          TLS certificates directory to use for encryption. See
>+          <link
>xlink:href="https://github.com/Syncplay/syncplay/wiki/TLS-support"/>.
>+        '';
>+      };
>+
>+      user = mkOption {
>+        type = types.str;
>+        default = "nobody";
>+        description = ''
>+          User to use when running Syncplay.
>+        '';
>+      };
>+
>+      group = mkOption {
>
>Is there any point in making user and group configurable? You could
>also try to use `DynamicUser`
>
>--
>You are receiving this because you modified the open/close state.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/67972#pullrequestreview-282713203

--
Nikolay.
