From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lean can't be built on i686
Date: Sun, 17 Nov 2019 00:29:17 +0000
Message-ID: <73493.c554688208@nixpkgs.nixlore.dev>
In-Reply-To: <73493@nixpkgs.nixlore.dev>
References: <73493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73493#issuecomment-554688208
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a test case:
```
extern long long xxx(long long a, long long b);

int main()
{
   xxx(1LL,2LL);
   return 0;
}
```
```
long long xxx(long long a, long long b)
{
   long long x1, x2;
   x1 = a / b;
   x2 = a % b;
   return x1+x2;
}
```
Compiling the second into DSO and linking with the first gives similar error message using g++.
