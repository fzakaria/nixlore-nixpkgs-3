From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up libpostal
Date: Tue, 10 Apr 2018 01:54:01 +0000
Message-ID: <38024.c379948417@nixpkgs.nixlore.dev>
In-Reply-To: <38024@nixpkgs.nixlore.dev>
References: <38024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38024#issuecomment-379948417
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I'm getting the idea of using a fixed-output derivation for the data files, in a similar vein to using `fetchurl`. However I'm looking at using `libpostal_data` as the build.sh. The problem is that this script appears non-deterministic. Look at: 

https://github.com/openvenues/libpostal/blob/027fbc5afc3d825aeab04e4de79b0363b437deec/src/libpostal_data#L122-L123

Furthermore the output of this script isn't just `tar.gz` files, but performs extraction into a particular directory structure. How do you specify the fixed output hash for this?

They create a structure like this:

```
├── address_expansions
│   └── address_dictionary.dat
├── address_parser
│   ├── address_parser_crf.dat
│   ├── address_parser_phrases.dat
│   ├── address_parser_postal_codes.dat
│   └── address_parser_vocab.trie
├── data_version
├── language_classifier
│   └── language_classifier.dat
├── last_updated
├── last_updated_language_classifier
├── last_updated_parser
├── numex
│   └── numex.dat
└── transliteration
    └── transliteration.dat

5 directories, 12 files
```

The `last_updated*` files are being created according to the current time.
