From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `emacsWithPackages` is broken after staging merge
Date: Wed, 03 Jan 2018 18:14:57 +0000
Message-ID: <33380.c355084848@nixpkgs.nixlore.dev>
In-Reply-To: <33380@nixpkgs.nixlore.dev>
References: <33380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33380#issuecomment-355084848
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My first attempt to bisect has run up against the fact that there are a large number of rebuild-the-world changes.  I did it by hand, and did `git bisect skip` for any change that threatened to rebuild everything.  Unfortunately, one of those is the culprit:
```
There are only 'skip'ped commits left to test.
The first bad commit could be any of:
114a9b625386e3ca4e142dce6ce8bcfcabea8fe3
bc23afe5c7fd9095b1e49fccc51a42a18dd220c4
5b74540c5be2ca4c47b61ef9d0776412266addeb
9cda2f5559bcbc8ca279521561f6096b35c7f07a
0f5c80463176f7b146e8ef1943a3bbd61d4cbaf0
3a50395ef226259694689da92b2fd636476abc67
4ad9a97e9678c70ca974c43fe3ef27f0e65af15a
a036473a0a0c6100fce316e1444fc33ec6674b85
7f3ca3e21a22fd3101b40cadb86899542dec2e35
a1cdc2011ed049cf8a7a0f2f7909d401dc8d9457
046f091e0d9853a81ce4d484a75cfa1b5fc9347d
bb18a3b5730ec1d29f4dc3a070dc753b0f9690bb
281fb9c222bc457e0f8b30f30453c2d89f96904b
e0f1739c75c5bd2618d90789627b173066656f78
76b590405a3e9211aecfc56126eb0dabddfd5e95
f083248290fb1268fba1beb8e1c353c4cb39528d
469fd8983276d851c19827cd9e78a89dd53a5914
We cannot bisect more!
```
So I'm going to restart the process using `git bisect run`, and we'll just have to wait...days, probably.
