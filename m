From: "acyuta108" <acyuta108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: init at 3.1.5
Date: Wed, 27 Mar 2019 14:39:58 +0000
Message-ID: <56387.c477186240@nixpkgs.nixlore.dev>
In-Reply-To: <56387@nixpkgs.nixlore.dev>
References: <56387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56387#issuecomment-477186240
X-GitHub-Login: acyuta108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The solution @erosenin provided actually included the cypress binary and was reproducible

Both solutions install the binary and depend on the npm steps. It is the standard way to install cypress in any project/system. I'll explain why.
In fact if you look closely, @erosennin [mentions](https://discourse.nixos.org/t/cypress-ui-testing-issue/2208/2?u=acyuta108) the env vars in his comment as described in my pull request.


The standard way is to `npm i cypress` which downloads the binary and caches it in the home directory. [See here](https://docs.cypress.io/guides/getting-started/installing-cypress.html#Binary-cache). Then the user runs it (`cypress run` or `cypress open`) from their project directory which includes the tests/specs to be run by the app (cypress).
For nix our solution is: The user (pre) installs the cypress binary using nix, and then when the user starts working on her project, she tells npm installer `. not to install the binary (`CYPRESS_INSTALL_BINARY=0`) and 2. run cypress from the nix-installed version, opposed to the one expected to be cached by `npm install cypress` (`CYPRESS_RUN_BINARY=./result/Cypress/Cypress`).

These ENV options are [documented by Cypress](https://docs.cypress.io/guides/getting-started/installing-cypress.html#Binary-cache) as well, which I am glad are available, otherwise we would have to inject/override somehow our binary (path).
