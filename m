From: "bbenoist" <bbenoist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox Extension Pack do not use requireFile (to prevent PUEL violations) anymore
Date: Mon, 24 Jun 2013 18:05:04 +0000
Message-ID: <672.c19924463@nixpkgs.nixlore.dev>
In-Reply-To: <672@nixpkgs.nixlore.dev>
References: <672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/672#issuecomment-19924463
X-GitHub-Login: bbenoist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really. According to what I have previously quoted, any end-user must download the binaries from the Downloads page:

```
This license applies if you download the full VirtualBox binaries from the Downloads page. 
```

By using nix-prefetch-url, you still not respect literally the license because the end users will not have to go to the page: nix-prefetch-url is directly using the binary download url. 

As I agree that this rule seems to be nonsense, we must respect their conditions whatever useless they are.

Even if counting downloads directly on the downloaded file rather than passing through a dedicated page is technically possible, this does not mean that virtualbox.org is counting this way...
They did mentioned a download count reason in the FAQ which may be true:

```
We do this because we would presently like to keep track of how many people are downloading these binaries.
```

In summary, you must use the "ambiguous" solution which is automatic but potentially buggy (depends of a dynamic page) or ask the user to go to the download page and find the URL or dowload the file by himself.
As I would prefer to rely on a reliable solution, the last proposal (asking the user) is the only correct one.

So, to my mind, the message should be:

```
In order to use the extension pack, you need to comply with the VirtualBox Personal Use and Evaluation License (PUEL) by downloading the related binaries (version ${version}) from:
https://www.virtualbox.org/wiki/Downloads

Once you have downloaded the file, please use the following command and re-run the installation:

nix-prefetch-url file://${filename}
```

with only using a filename variable in the nix-prefetch-url instead of url.

My :trollface: side would have added this:

```
The correct download URL should be:
 ${url}
```

but I fear misinterpretations :fearful: 

It would be nice to have a method to quantify the total number of hours lost in the world by such licensing restrictions, maybe this would help lawyers to make some more realistic and user-friendly licenses :rage:

There even exists some US restriction preventing some software to be used in certain people resigin in countries listed in the US OFAC such as Cuba, Iran, North Korea, Sudan, and Syria which has several issues (see http://sourceforge.net/blog/clarifying-sourceforgenets-denial-of-site-access-for-certain-persons-in-accordance-with-us-law/ for an example with sourceforge)... :dizzy_face:
