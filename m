From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CadQuery, CQ-editor and cqparts
Date: Wed, 07 Aug 2019 02:42:55 +0000
Message-ID: <65830.c518916785@nixpkgs.nixlore.dev>
In-Reply-To: <65830@nixpkgs.nixlore.dev>
References: <65830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65830#issuecomment-518916785
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think cqparts is ready for packaging just yet. It currently imports FreeCAD, with a comment [`# FIXME: remove freecad dependency from this module... right now I'm just trying to get it working.`](https://github.com/cqparts/cqparts/blob/61fa9753d1b875fc7ebcba37c57dbada3b7e7a82/src/cqparts/utils/geometry.py#L4).
I'll have another go at it when they get around to removing FreeCAD as a dependency. 
As a note for either myself or anyone else who picks cqparts up, it's going to need a preconfigure phase something like
```
cd source/deployment
python3 make-setup.py --lib cqparts
```
The [readme in the deployment directory](https://github.com/cqparts/cqparts/tree/20180530/deployment) has more info.

Also, the cqparts GitHub repo is actually 11 Python libraries all in one, the actual cqparts library and other libraries for various part catalogues like cqparts_bearings. Can I combine 11 libraries into one nixpkgs package? Should I? It feels a bit unorganised adding 10 extra, almost identical packages to nixpkgs.
