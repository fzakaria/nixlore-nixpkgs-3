From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] shared yarnPackages.nix to reduce evaluation overhead
Date: Sun, 29 Mar 2020 18:07:21 +0000
Message-ID: <83499.c605676397@nixpkgs.nixlore.dev>
In-Reply-To: <83499@nixpkgs.nixlore.dev>
References: <83499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83499#issuecomment-605676397
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if I understand the topic of this discussion correctly, the goal is to reduce the overhead of yarn packages by allowing them to share common dependencies? and that node2nix could potentially solve this problem?

About using node2nix to generate expressions for yarn packages: I believe this (in theory) is very well possible because from a conceptual point of view the package managers are very similar, e.g. they use the same `package.json` format and the same dependency concepts. Furthermore, both package managers (although yarn was clearly the pioneer in this area) support lock files.

To get yarn support, we need to do two things. The easy part is that we can create a `node2nix` sub module that interprets yarn lock files, that probably has a very similar structure to the NPM lock file generation. The second thing we need is a build environment that runs yarn package manager, so that possible build scripts can be executed. This currently is very hard to do, because the `nodeEnv` implementation is very complicated and needs to be simplified/split. This is something I'm currently investigating, but that will take a bit of time to complete.

Although it is theoretically possible to use `node2nix` for yarn deployments, there is another important reason why `yarn2nix` exits -- in addition to making it possible to deploy yarn packages from Nix, it also works entirely lock file driven.

`node2nix`, on the contrary, is also a generator that has its own implementation of NPM's dependency resolution algorithm to work with projects and direct installation from the NPM registry that lack lock files. With the generator you get all kinds of nice things in return (such as convenient end-user package deployments from the NPM registry), but it makes the integration process very complicated and time consuming.

The advantage that `yarn2nix` users see is that no generation is needed -- you can directly use all relevant deployment properties from a lock file that already exists making the process very simple.

But there are limitations to this process obviously -- some dependencies from yarn lock files cannot be used out of the box, because they lack the information that Nix needs, such as the output hashes of Git checkouts, and tarballs that can be downloaded from external HTTP/HTTPS sites.

Furthermore, as far as I know, `yarn2nix` also does not run yarn in a derivation. This means that more complex projects that need build script will not run out of the box.

I had quite a few discussions with a variety of people about this in the past and it seems that the preferences among Nix users differ -- some people prefer accuracy and accept the slow generation process, others can live with the `yarn2nix` limitations and prefer the speed/integration simplicity. 

That's also an important reason why both generators exist, and (for example) why I created `node2nix` as a new tool, rather than resuming `npm2nix` that is now completely abandoned.
