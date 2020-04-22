From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: switch to 12
Date: Wed, 22 Apr 2020 18:47:59 +0000
Message-ID: <85764.c617962815@nixpkgs.nixlore.dev>
In-Reply-To: <85764@nixpkgs.nixlore.dev>
References: <85764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85764#issuecomment-617962815
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was interested if any package was restricted to a max. `node` version, so

`
jq -r '.[] | select(type=="string")' node-packages-v10.json | xargs -I@ yarn info -s --json @ | jq -s -r '.[].data | [.name?, .engines?.node?] | join(" ")' | tee version-restrictions.txt
`
@angular/cli >= 10.13.0
@antora/cli >=8.11.0
@antora/site-generator-default >=8.11.0
@bitwarden/cli
@vue/cli >=8.9
@webassemblyjs/cli
@webassemblyjs/repl
@webassemblyjs/wasm-strip
@webassemblyjs/wasm-text-gen
@webassemblyjs/wast-refmt
alloy >=0.10
asar >=10.12.0
bash-language-server >=8.0.0
bower >=0.10.0
bower2nix
browserify >= 0.8
castnow
clean-css >= 4.0
coc-css
coc-emmet
coc-eslint
coc-git
coc-go
coc-highlight
coc-html
coc-imselect
coc-java
coc-jest
coc-json
coc-lists
coc-metals
coc-pairs
coc-prettier
coc-python
coc-r-lsp
coc-rls
coc-smartf
coc-snippets
coc-solargraph
coc-stylelint
coc-tabnine
coc-tslint
coc-tslint-plugin
coc-tsserver
coc-vetur
coc-vimtex
coc-wxml
coc-yaml
coc-yank
coffee-script >=0.8.0
coinmon >=6.0.0
configurable-http-proxy >= 6.0
cordova >=6.0.0
cpy-cli >=8
create-cycle-app
create-react-app >=8
create-react-native-app
csslint >=0.10.0
dat
dhcp >=5.10.0
dnschain >=0.10.x
dockerfile-language-server-nodejs *
elasticdump >=8.0.0
elm-oracle >=0.12.0
emoj >=10
emojione
eslint ^8.10.0 || ^10.13.0 || >=11.10.1
eslint_d
fkill-cli >=10
forever >=6
git-run
git-ssb
git-standup
gitmoji-cli >=10
graphql-cli
grunt-cli >=4
gtop >=4.0.0
gulp >= 0.10
gulp-cli >= 0.10
html-minifier >=6
htmlhint
http-server >=6
hueadm *
imapnotify
indium
insect
ionic >=8.9.4
ios-deploy
jake *
javascript-typescript-langserver >=6.0.0
joplin >=10.0.0
js-beautify
js-yaml
jsdoc >=8.15.0
jshint
json >=0.10.0
json-diff *
json-refs >=0.8
json-server >=10
jsonlint >= 0.6
karma >= 10
lcov-result-merger >=4
leetcode-cli >=4
lerna >= 6.9.0
less >=6
less-plugin-clean-css >=0.4.2
live-server >=0.10.0
livedown
madoko >=0.10.0
markdown-link-check
mathjax
meat >0.6.0
meguca
mocha >= 8.0.0
multi-file-swagger
neovim
nijs
node-gyp >= 6.0.0
node-gyp-build
node-inspector >=0.8.0
node-pre-gyp
node-red >=8
node2nix
nodemon >=8.10.0
npm 6 >=6.2.0 || 8 || >=9.3.0
npm-check-updates >=8
ocaml-language-server >=6.9.1
parcel-bundler >= 6.0.0
parsoid
peerflix
peerflix-server >=6
pnpm >=10.13
postcss-cli >=10
prettier >=10.13.0
pscid
pulp >= 4
purescript-psa
react-native-cli >=4
react-tools >=0.10.0
reveal.js >=9.0.0
s3http
semver >=10
serve
serverless >=6.0
shout
sloc
smartdc >=0.8.14
snyk >=8
socket.io
speed-test >=8
ssb-server
stackdriver-statsd-backend
stf >= 6.9
svgo >=4.0.0
swagger
tern
textlint >=6.0.0
textlint-plugin-latex
textlint-rule-abbr-within-parentheses
textlint-rule-alex
textlint-rule-common-misspellings
textlint-rule-diacritics >=8.6
textlint-rule-en-max-word-count
textlint-rule-max-comma
textlint-rule-no-start-duplicated-conjunction
textlint-rule-period-in-list-item
textlint-rule-stop-words >=8.9
textlint-rule-terminology >=8.9
textlint-rule-unexpanded-acronym
textlint-rule-write-good >=6
thelounge >=10.15.0
three
tiddlywiki >=0.8.2
titanium >=4.0
triton >=0.10
tsun
ttf2eot
typescript >=4.2.0
typescript-language-server
uglify-js >=0.8.0
ungit >=10.18
vscode-css-languageserver-bin *
vscode-html-languageserver-bin *
vue-cli >=6.0.0
vue-language-server >=6
web-ext >=10.0.0
webpack >=6.11.5
webpack-cli >=6.11.5
webpack-dev-server >= 6.11.5
copy-webpack-plugin >= 6.9.0
webtorrent-cli >=10
wring
write-good >=6
yaml-language-server *
yarn >=4.0.0
yo >=8

Which seems not to be the case, so i guess its fine, though the dependencies of the packages were not checked right here.
