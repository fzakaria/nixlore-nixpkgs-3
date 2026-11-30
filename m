From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] buildRubyGem, bundlerEnv, ruby.withPackages: enable strictDeps, structuredAttrs
Date: Mon, 30 Nov 2026 16:58:55 +0000
Message-ID: <595670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595670
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130165855.khAw97RAmvCoLJDRjGwFpULXoMVBMtKw-xivFrFA2NY@z>

Depends on https://github.com/NixOS/nixpkgs/pull/595519 (merged into staging).

~The `strictDeps` for `buildEnv` should be cleaned up when https://github.com/NixOS/nixpkgs/pull/555734 is merged (I'm the author of that PR as well, so I'll clean it up when that one moves forward).~

Testing was simiar to the recent Perl migration: all packages in the `rubyPackages` package set (and related in-tree packages) were built as-is and built with `.override { strictDeps = true; __structuredAttrs = true; }` and the CA hashes compared:

rubyPackages.CFPropertyList

rubyPackages.actioncable

rubyPackages.actionmailbox

rubyPackages.actionmailer

rubyPackages.actionpack

rubyPackages.actiontext

rubyPackages.actionview

rubyPackages.activejob

rubyPackages.activemodel

rubyPackages.activerecord

rubyPackages.activestorage

rubyPackages.activesupport

rubyPackages.addressable

rubyPackages.algoliasearch

rubyPackages.ansi

rubyPackages.ast

rubyPackages.atk

rubyPackages.atomos

rubyPackages.awesome_print

rubyPackages.backport

rubyPackages.bacon

rubyPackages.base64

rubyPackages.benchmark

rubyPackages.bigdecimal

rubyPackages.bindata

rubyPackages.builder

rubyPackages.byebug

rubyPackages.cairo

rubyPackages.cairo-gobject

rubyPackages.camping

rubyPackages.certified

rubyPackages.cf-uaa-lib

rubyPackages.cf-uaac

rubyPackages.cgi

rubyPackages.charlock_holmes

rubyPackages.childprocess

rubyPackages.claide

rubyPackages.clamp

rubyPackages.cld3

rubyPackages.cocoapods

rubyPackages.cocoapods-acknowledgements

rubyPackages.cocoapods-art

rubyPackages.cocoapods-browser

rubyPackages.cocoapods-clean

rubyPackages.cocoapods-clean_build_phases_scripts

rubyPackages.cocoapods-core

rubyPackages.cocoapods-coverage

rubyPackages.cocoapods-deintegrate

rubyPackages.cocoapods-dependencies

rubyPackages.cocoapods-deploy

rubyPackages.cocoapods-disable-podfile-validations

rubyPackages.cocoapods-downloader

rubyPackages.cocoapods-expert-difficulty

rubyPackages.cocoapods-fix-react-native

rubyPackages.cocoapods-generate

rubyPackages.cocoapods-git_url_rewriter

rubyPackages.cocoapods-keys

rubyPackages.cocoapods-open

rubyPackages.cocoapods-plugins

rubyPackages.cocoapods-search

rubyPackages.cocoapods-testing

rubyPackages.cocoapods-trunk

rubyPackages.cocoapods-try

rubyPackages.cocoapods-try-release-fix

rubyPackages.cocoapods-update-if-you-dare

rubyPackages.cocoapods-whitelist

rubyPackages.cocoapods-wholemodule

rubyPackages.coderay

rubyPackages.coffee-script

rubyPackages.coffee-script-source

rubyPackages.colorator

rubyPackages.colored2

rubyPackages.commonmarker

rubyPackages.concurrent-ruby

rubyPackages.connection_pool

rubyPackages.cookiejar

rubyPackages.crabstone

rubyPackages.crass

rubyPackages.csv

rubyPackages.curb

rubyPackages.curses

rubyPackages.daemons

rubyPackages.data_objects

rubyPackages.date

rubyPackages.debug

rubyPackages.dentaku

rubyPackages.dep-selector-libgecode

rubyPackages.diff-lcs

rubyPackages.differ

rubyPackages.digest-sha3

rubyPackages.dip

rubyPackages.dnsruby

rubyPackages.do_sqlite3

rubyPackages.docile

rubyPackages.domain_name

rubyPackages.dotenv

rubyPackages.drb

rubyPackages.elftools

rubyPackages.em-http-request

rubyPackages.em-socksify

rubyPackages.em-websocket

rubyPackages.erb

rubyPackages.erb-formatter

rubyPackages.erubi

rubyPackages.escape

rubyPackages.ethon

rubyPackages.eventmachine

rubyPackages.excon

rubyPackages.execjs

rubyPackages.faraday

rubyPackages.faraday-net_http

rubyPackages.ffi

rubyPackages.ffi-compiler

rubyPackages.ffi-rzmq-core

rubyPackages.fiddle

rubyPackages.fog-core

rubyPackages.fog-dnsimple

rubyPackages.fog-json

rubyPackages.formatador

rubyPackages.forwardable

rubyPackages.forwardable-extended

rubyPackages.fourflusher

rubyPackages.fuzzy_match

rubyPackages.gdk3

rubyPackages.gdk_pixbuf2

rubyPackages.gemoji

rubyPackages.gettext

rubyPackages.gh_inspector

rubyPackages.gio2

rubyPackages.git

rubyPackages.github-pages

rubyPackages.github-pages-health-check

rubyPackages.gitlab-markup

rubyPackages.glib2

rubyPackages.globalid

rubyPackages.gobject-introspection

rubyPackages.gpgme

rubyPackages.gtk3

rubyPackages.haml

rubyPackages.hashie

rubyPackages.highline

rubyPackages.hike

rubyPackages.hitimes

rubyPackages.hpricot

rubyPackages.html-pipeline

rubyPackages.htmlbeautifier

rubyPackages.http

rubyPackages.http-accept

rubyPackages.http-cookie

rubyPackages.http-form_data

rubyPackages."http_parser.rb"

rubyPackages.httpclient

rubyPackages.i18n

rubyPackages.iconv

rubyPackages.idn-ruby

rubyPackages.indieweb-endpoints

rubyPackages.io-console

rubyPackages.irb

rubyPackages.jaro_winkler

rubyPackages.jbuilder

rubyPackages.jekyll

rubyPackages.jekyll-archives

rubyPackages.jekyll-avatar

rubyPackages.jekyll-coffeescript

rubyPackages.jekyll-commonmark

rubyPackages.jekyll-commonmark-ghpages

rubyPackages.jekyll-default-layout

rubyPackages.jekyll-favicon

rubyPackages.jekyll-feed

rubyPackages.jekyll-gist

rubyPackages.jekyll-github-metadata

rubyPackages.jekyll-include-cache

rubyPackages.jekyll-mentions

rubyPackages.jekyll-optional-front-matter

rubyPackages.jekyll-paginate

rubyPackages.jekyll-readme-index

rubyPackages.jekyll-redirect-from

rubyPackages.jekyll-relative-links

rubyPackages.jekyll-remote-theme

rubyPackages.jekyll-sass-converter

rubyPackages.jekyll-seo-tag

rubyPackages.jekyll-sitemap

rubyPackages.jekyll-spaceship

rubyPackages.jekyll-swiss

rubyPackages.jekyll-theme-architect

rubyPackages.jekyll-theme-cayman

rubyPackages.jekyll-theme-dinky

rubyPackages.jekyll-theme-hacker

rubyPackages.jekyll-theme-leap-day

rubyPackages.jekyll-theme-merlot

rubyPackages.jekyll-theme-midnight

rubyPackages.jekyll-theme-minimal

rubyPackages.jekyll-theme-modernist

rubyPackages.jekyll-theme-primer

rubyPackages.jekyll-theme-slate

rubyPackages.jekyll-theme-tactile

rubyPackages.jekyll-theme-time-machine

rubyPackages.jekyll-titles-from-headings

rubyPackages.jekyll-watch

rubyPackages.jekyll-webmention_io

rubyPackages.jemoji

rubyPackages.jmespath

rubyPackages.json

rubyPackages.json-schema

rubyPackages.json_pure

rubyPackages.jsonpath

rubyPackages.jwt

rubyPackages.keystone-engine

rubyPackages.kramdown

rubyPackages.kramdown-parser-gfm

rubyPackages.kramdown-rfc2629

rubyPackages.language_server-protocol

rubyPackages.launchy

rubyPackages.libxml-ruby

rubyPackages.link-header-parser

rubyPackages.lint_roller

rubyPackages.liquid

rubyPackages.listen

rubyPackages.llhttp-ffi

rubyPackages.locale

rubyPackages.logger

rubyPackages.loofah

rubyPackages.mab

rubyPackages.magic

rubyPackages.mail

rubyPackages.marcel

rubyPackages.markaby

rubyPackages.matrix

rubyPackages.mercenary

rubyPackages.method_source

rubyPackages.mime-types

rubyPackages.mime-types-data

rubyPackages.mini_magick

rubyPackages.mini_mime

rubyPackages.mini_portile2

rubyPackages.minima

rubyPackages.minitest

rubyPackages.molinillo

rubyPackages.msgpack

rubyPackages.multi_json

rubyPackages.mustermann

rubyPackages.mutex_m

rubyPackages.mysql2

rubyPackages.nanaimo

rubyPackages.nap

rubyPackages.native-package-installer

rubyPackages.ncursesw

rubyPackages.net-http

rubyPackages.net-http-persistent

rubyPackages.net-imap

rubyPackages.net-pop

rubyPackages.net-protocol

rubyPackages.net-scp

rubyPackages.net-smtp

rubyPackages.net-ssh

rubyPackages.netrc

rubyPackages.nio4r

rubyPackages.nokogiri

rubyPackages.observer

rubyPackages.octokit

rubyPackages.og-corefoundation

rubyPackages.one_gadget

rubyPackages.openssl

rubyPackages.optimist

rubyPackages.opus-ruby

rubyPackages.os

rubyPackages.ostruct

rubyPackages.ovirt-engine-sdk

rubyPackages.pandocomatic

rubyPackages.pango

rubyPackages.parallel

rubyPackages.parser

rubyPackages.paru

rubyPackages.pastel

rubyPackages.pathutil

rubyPackages.patron

rubyPackages.pcaprub

rubyPackages.pg

rubyPackages.pkg-config

rubyPackages.polyglot

rubyPackages.pp

rubyPackages.prettier

rubyPackages.prettier_print

rubyPackages.prettyprint

rubyPackages.prime

rubyPackages.prism

rubyPackages.process_executer

rubyPackages.pry

rubyPackages.pry-byebug

rubyPackages.pry-doc

rubyPackages.psych

rubyPackages.public_suffix

rubyPackages.puma

rubyPackages.pwntools

rubyPackages.racc

rubyPackages.rack

rubyPackages.rack-protection

rubyPackages.rack-session

rubyPackages.rack-test

rubyPackages.rackup

rubyPackages.rails

rubyPackages.rails-dom-testing

rubyPackages.rails-html-sanitizer

rubyPackages.railties

rubyPackages.rainbow

rubyPackages.rake

rubyPackages.rb-fsevent

rubyPackages.rb-inotify

rubyPackages.rb-readline

rubyPackages.rbnacl

rubyPackages.rbs

rubyPackages.rchardet

rubyPackages.rdoc

rubyPackages.re2

rubyPackages.red-colors

rubyPackages.redcarpet

rubyPackages.redis

rubyPackages.redis-client

rubyPackages.redis-rack

rubyPackages.redis-store

rubyPackages.regexp_parser

rubyPackages.reline

rubyPackages.rest-client

rubyPackages.reverse_markdown

rubyPackages.rexml

rubyPackages.rmagick

rubyPackages.rmate

rubyPackages.rouge

rubyPackages.rpam2

rubyPackages.rspec

rubyPackages.rspec-core

rubyPackages.rspec-expectations

rubyPackages.rspec-mocks

rubyPackages.rspec-support

rubyPackages.rubocop

rubyPackages.rubocop-ast

rubyPackages.rubocop-performance

rubyPackages.ruby-graphviz

rubyPackages.ruby-keychain

rubyPackages.ruby-libvirt

rubyPackages.ruby-lsp

rubyPackages.ruby-lxc

rubyPackages.ruby-macho

rubyPackages.ruby-progressbar

rubyPackages.ruby-terminfo

rubyPackages.ruby-vips

rubyPackages.ruby2_keywords

rubyPackages.ruby2ruby

rubyPackages.ruby_parser

rubyPackages.rubyserial

rubyPackages.rubyzip

rubyPackages.rugged

rubyPackages.safe_yaml

rubyPackages.sass

rubyPackages.sass-listen

rubyPackages.sassc

rubyPackages.sawyer

rubyPackages.scrypt

rubyPackages.seccomp-tools

rubyPackages.securerandom

rubyPackages.semian

rubyPackages.sequel

rubyPackages.sequel_pg

rubyPackages.sexp_processor

rubyPackages.simplecov

rubyPackages.simplecov-html

rubyPackages.simplecov_json_formatter

rubyPackages.simpleidn

rubyPackages.sinatra

rubyPackages.singleton

rubyPackages.slather

rubyPackages.slop

rubyPackages.snappy

rubyPackages.snmp

rubyPackages.solargraph

rubyPackages.sqlite3

rubyPackages.standard

rubyPackages.standard-custom

rubyPackages.standard-performance

rubyPackages.stringio

rubyPackages.syntax_tree

rubyPackages.syntax_tree-haml

rubyPackages.syntax_tree-rbs

rubyPackages.taglib-ruby

rubyPackages.temple

rubyPackages.terminal-table

rubyPackages.text

rubyPackages.thor

rubyPackages.thrift

rubyPackages.tilt

rubyPackages.timeout

rubyPackages.tiny_tds

rubyPackages.track_open_instances

rubyPackages.treetop

rubyPackages.tsort

rubyPackages.tty-color

rubyPackages.tty-command

rubyPackages.tty-option

rubyPackages.typhoeus

rubyPackages.tzinfo

rubyPackages.uglifier

rubyPackages.unf_ext

rubyPackages.unicode-blocks

rubyPackages.unicode-display_width

rubyPackages.unicode-emoji

rubyPackages.unicode-name

rubyPackages.unicode-scripts

rubyPackages.unicode-types

rubyPackages.uri

rubyPackages.useragent

rubyPackages.uuid4r

rubyPackages.webmention

rubyPackages.webrick

rubyPackages.websocket-driver

rubyPackages.websocket-extensions

rubyPackages.whois

rubyPackages.xcodeproj

rubyPackages.xctasks

rubyPackages.yard

rubyPackages.yard-activesupport-concern

rubyPackages.yard-solargraph

rubyPackages.zeitwerk

rubyPackages.zookeeper # Not reproducible

# buildRubyGem

anystyle-cli

bundix

bundler

dawarich

flatito

gist

github-linguist # Not reproducible

# gitlab

hss

redmine

tmuxinator

vagrant # unfree

discourse

# bundlerEnv

bundler-audit

cewl

cfn-nag

compass

docuseal

evil-winrm

fluentd

foreman

ghi

git-fame

greenlight

hiera-eyaml

homesick

html-proofer

license_finder

lvmsync

maphosts

mastodon

metasploit

mpdcron

papertrail

polar

pws

reckon

ronin

ronn

sure

teamocil

terraspace

timetrap

tree-from-tags

uniscribe

watson-ruby

whatweb

zammad

zfstools
```
[!] Broken packages before:
  vagrant # unfree
[✗] Broken packages after:
  vagrant # unfree
[✗] Broken CA:
  rubyPackages.zookeeper # Not reproducible https://github.com/NixOS/nixpkgs/issues/598713
  github-linguist # Not reproducible https://github.com/NixOS/nixpkgs/issues/600287
```
I think this PR is now ready to go.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595670
base-commit: 85796a4587e9e52e3cecf5dad9504076cf54eb0a
