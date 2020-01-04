From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 19.2.7 -> 19.3.1
Date: Sat, 04 Jan 2020 12:08:21 +0000
Message-ID: <76496.c570780235@nixpkgs.nixlore.dev>
In-Reply-To: <76496@nixpkgs.nixlore.dev>
References: <76496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76496#issuecomment-570780235
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Enzime 

It should be safe to remove that patch now, but you might want to verify that you're not hitting:

```
   if (!st.st_mtime) {
      fprintf(stderr, "Mesa: The provided filesystem timestamp for the cache "
              "is bogus! Disabling On-disk cache.\n");
      return false;
   }
```

If the cache is being populated then it's fine.  I had a look through all the drivers and they all seem to do sensible things now.
