From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium won't start under a grsecurity kernel
Date: Thu, 04 Aug 2016 16:12:08 +0000
Message-ID: <17460.c237602655@nixpkgs.nixlore.dev>
In-Reply-To: <17460@nixpkgs.nixlore.dev>
References: <17460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17460#issuecomment-237602655
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the rest of the conversation (by the way, y'all should hang out in #grsecurity on oftc):
```
[12:06:56]  <strcat>    copumpkin: unpriv user namespaces expose a HUGE amount of additional code to unpriv users
[12:07:14]  <copumpkin> ah
[12:07:20]  <strcat>    copumpkin: makes local priv escalation much easier when you have a whole bunch of extra mount, networking (netfilter, etc.) code exposed
[12:07:24]  <spender>   and their strategy to exposing more code is to first expose it
[12:07:28]  <copumpkin> :)
[12:07:33]  <spender>   then add little tweaks after they get owned a dozen times
[12:07:50]  <copumpkin> we're just trying to get proper grsecurity support in NixOS and someone's complaining that the chromium sandbox stops working with the kernel
[12:07:59]  <copumpkin> is there a "proper" way to do that?
[12:08:15]  <copumpkin> (your motivation makes sense btw, I've found them concerning)
[12:09:19]  <strcat>    copumpkin: the chromium sandbox still works, if you enable the setuid sandbox
[12:09:34]  <copumpkin> yeah, but I think they just phased that out as of a couple of weeks ago
[12:09:38]  <copumpkin> saying it was mostly irrelevant now :)
[12:09:43]  <strcat>    copumpkin: I think it's still supported
[12:09:49]  <copumpkin> ah
[12:10:01]  <strcat>    chrome://sandbox/
[12:10:05]  <strcat>    Sandbox Status
[12:10:07]  <strcat>    SUID Sandbox Yes
[12:10:09]  <strcat>    Namespace Sandbox No
[12:10:18]  <copumpkin> so the pattern for user namespaces is setuid, then voluntarily reduce powers, then take user namespace?
[12:10:24]  <copumpkin> (in general)
[12:10:28]  <strcat>    or just don't use user namespaces
[12:10:41]  <strcat>    the only real reason people use them is unpriv access to namespaces
[12:10:53]  <strcat>    they aren't particularly useful themselves, all they do is map a range of uids to another
[12:10:55]  <copumpkin> and y'all just took that away anyway, I guess :)
[12:11:22]  <strcat>    chrome sandbox on android where they got to decide how to implement it doesn't use user namespaces
[12:11:30]  <copumpkin> okay, I'll think about it and pass on the knowledge to the folks implementing NixOS support
[12:11:32]  <copumpkin> thanks
```
