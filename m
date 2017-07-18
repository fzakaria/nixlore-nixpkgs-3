From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {terminology,ephoto,rage,econnman}: wrap libcurl.so in LD_LIBRARY_PATH
Date: Tue, 18 Jul 2017 14:14:14 +0000
Message-ID: <25412.c316076953@nixpkgs.nixlore.dev>
In-Reply-To: <25412@nixpkgs.nixlore.dev>
References: <25412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25412#issuecomment-316076953
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is it a problem that curl is not available? It seems that these programs work fine without curl.

@vbgl I have asked on the `e-users` mailing list and the [answer](https://sourceforge.net/p/enlightenment/mailman/message/35948751/) is:

>> When running terminology (and also ephoto, rage and econnman) on NixOS,
>> I am getting a missing library dependency message about libcurl.so:
>>
>>     $ terminology
>>     ERR<18518>:ecore_con lib/ecore_con/ecore_con_url_curl.c:288 _c_init()
>> Could not find libcurl.so.5, libcurl.so.4
>>
>> libcurl.so is not listed by ldd, though:
>>
>>     $ ldd $(readlink -f $(which terminology)) | grep -i curl
>>     $
>
> because we runtime link it by hand in code (dlopen it)
>
>> See https://github.com/NixOS/nixpkgs/pull/25412 for more details.
>>
>> Is libcurl really needed for terminology?
>
> it's how it does gravatars when you mouse over an email address, and how when
> you click on a url to a video file. image etc. it will download it itself and
> display it... so yes - it's needed for such feature to work. otherwise they
> will fail.

Therefore in order to get full functionality, the dependency is needed.
