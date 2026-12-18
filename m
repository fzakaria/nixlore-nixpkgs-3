From: "fk29g" <fk29g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teamspeak6-client: 6.0.0-beta5.2 -> 6.0.0-beta5.3, fetch from Internet Archive
Date: Fri, 18 Dec 2026 01:00:03 +0000
Message-ID: <601375.c7826362267@nixpkgs.nixlore.dev>
In-Reply-To: <601375@nixpkgs.nixlore.dev>
References: <601375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601375#issuecomment-7826362267
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review!

>> +    curl --fail --silent --show-error "https://teamspeak.com/en/downloads/#ts6client" |
>> +    grep -o 'https://files.teamspeak-services.com/pre_releases/client/.*/teamspeak-client.tar.xz' |
>> +    head -n1
> Nit: at a glance these look like separate statements due to (lack of) indentation.

Fair.

> shellcheck SC2155: Declare and assign separately to avoid masking return values.
>     local resp
>     resp=$(curl -L --fail --silent --show-error \
>         "https://archive.org/wayback/available?url=$1")

Good catch, should've run shellcheck myself before, honestly.

I applied both of your suggestions.
