From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitit is broken
Date: Fri, 09 Feb 2018 01:58:14 +0000
Message-ID: <32377.c364311524@nixpkgs.nixlore.dev>
In-Reply-To: <32377@nixpkgs.nixlore.dev>
References: <32377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32377#issuecomment-364311524
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srid If you jailbreak `filestore`, it still builds, yet `gitit` version bounds need to be changed as well:
```
Setup: Encountered missing dependencies:
aeson >=0.7 && <1.2,
feed >=0.3.6 && <0.4,
happstack-server >=7.0 && <7.5,
pandoc >=1.12.4 && <1.20,
time >=1.1 && <1.8
builder for ‘/nix/store/ig6g2zf5jmrvxg31m2ap00wx3ssppfxf-gitit-0.12.2.1.drv’ failed with exit code 1
```
Just jailbreaking `gitit` doesn’t work, though, as the current `hoauth` fixes are not yet released on hackage.

Building from master, a few bounds are still wrong and `pandoc` and `feed` have jumped major versions, `feed` seems to have changed its comlete interface to `Text`:
```
src/Network/Gitit/Feed.hs:54:38: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Maybe Text.Atom.Feed.URI
        Actual type: Maybe [Char]
    • In the ‘genURI’ field of a record
      In the expression:
        Generator
          {genURI = Just "http://github.com/jgm/gitit",
           genVersion = Just (showVersion version), genText = "gitit"}
      In an equation for ‘gititGenerator’:
          gititGenerator
            = Generator
                {genURI = Just "http://github.com/jgm/gitit",
                 genVersion = Just (showVersion version), genText = "gitit"}
   |
54 | gititGenerator = Generator {genURI = Just "http://github.com/jgm/gitit"
   |                                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Network/Gitit/Feed.hs:55:51: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Maybe Data.Text.Internal.Text
        Actual type: Maybe String
    • In the ‘genVersion’ field of a record
      In the expression:
        Generator
          {genURI = Just "http://github.com/jgm/gitit",
           genVersion = Just (showVersion version), genText = "gitit"}
      In an equation for ‘gititGenerator’:
          gititGenerator
            = Generator
                {genURI = Just "http://github.com/jgm/gitit",
                 genVersion = Just (showVersion version), genText = "gitit"}
   |
55 |                                    , genVersion = Just (showVersion version)
   |                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Network/Gitit/Feed.hs:56:48: error:
    • Couldn't match expected type ‘Data.Text.Internal.Text’
                  with actual type ‘[Char]’
    • In the ‘genText’ field of a record
      In the expression:
        Generator
          {genURI = Just "http://github.com/jgm/gitit",
           genVersion = Just (showVersion version), genText = "gitit"}
      In an equation for ‘gititGenerator’:
          gititGenerator
            = Generator
                {genURI = Just "http://github.com/jgm/gitit",
                 genVersion = Just (showVersion version), genText = "gitit"}
   |
56 |                                    , genText = "gitit"}
   |                                                ^^^^^^^

src/Network/Gitit/Feed.hs:62:34: error:
    • Couldn't match type ‘xml-types-0.3.6:Data.XML.Types.Element’
                     with ‘Element’
      NB: ‘Element’
            is defined in ‘Text.XML.Light.Types’ in package ‘xml-1.3.14’
          ‘xml-types-0.3.6:Data.XML.Types.Element’
            is defined in ‘Data.XML.Types’ in package ‘xml-types-0.3.6’
      Expected type: Feed -> Element
        Actual type: Feed -> xml-types-0.3.6:Data.XML.Types.Element
    • In the second argument of ‘(.)’, namely ‘xmlFeed’
      In the expression: ppTopElement . xmlFeed
      In an equation for ‘xmlFeedToString’:
          xmlFeedToString = ppTopElement . xmlFeed
   |
62 | xmlFeedToString = ppTopElement . xmlFeed
   |                                  ^^^^^^^

src/Network/Gitit/Feed.hs:72:81: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Date
        Actual type: String
    • In the sixth argument of ‘generateEmptyfeed’, namely
        ‘(formatFeedTime now)’
      In the expression:
        generateEmptyfeed
          generator (fcTitle cfg) home mbPath persons (formatFeedTime now)
      In an equation for ‘basefeed’:
          basefeed
            = generateEmptyfeed
                generator (fcTitle cfg) home mbPath persons (formatFeedTime now)
   |
72 |       basefeed = generateEmptyfeed generator (fcTitle cfg) home mbPath persons (formatFeedTime now)
   |                                                                                 ^^^^^^^^^^^^^^^^^^

src/Network/Gitit/Feed.hs:113:39: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Text.Atom.Feed.URI
        Actual type: [Char]
    • In the second argument of ‘($)’, namely
        ‘home ++ "_feed/" ++ escape (fromMaybe "" mbPath)’
      In the expression:
        (nullLink $ home ++ "_feed/" ++ escape (fromMaybe "" mbPath))
      In the expression:
        (nullLink $ home ++ "_feed/" ++ escape (fromMaybe "" mbPath))
          {linkRel = Just (Left "self")}
    |
113 |             feedLinks = [ (nullLink $ home ++ "_feed/" ++ escape (fromMaybe "" mbPath))
    |                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Network/Gitit/Feed.hs:114:39: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Maybe
                       (Either Text.Atom.Feed.NCName Text.Atom.Feed.URI)
        Actual type: Maybe (Either [Char] Text.Atom.Feed.URI)
    • In the ‘linkRel’ field of a record
      In the expression:
        (nullLink $ home ++ "_feed/" ++ escape (fromMaybe "" mbPath))
          {linkRel = Just (Left "self")}
      In the ‘feedLinks’ field of a record
    |
114 |                            {linkRel = Just (Left "self")}]
    |                                       ^^^^^^^^^^^^^^^^^^

src/Network/Gitit/Feed.hs:116:31: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Text.Atom.Feed.URI
        Actual type: String
    • In the first argument of ‘nullFeed’, namely ‘home’
      In the expression: nullFeed home (TextString title) now
      In an equation for ‘baseNull’:
          baseNull = nullFeed home (TextString title) now
    |
116 |     where baseNull = nullFeed home (TextString title) now
    |                               ^^^^

src/Network/Gitit/Feed.hs:116:48: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Data.Text.Internal.Text
        Actual type: String
    • In the first argument of ‘TextString’, namely ‘title’
      In the second argument of ‘nullFeed’, namely ‘(TextString title)’
      In the expression: nullFeed home (TextString title) now
    |
116 |     where baseNull = nullFeed home (TextString title) now
    |                                                ^^^^^

src/Network/Gitit/Feed.hs:122:50: error:
    • Couldn't match expected type ‘Data.Text.Internal.Text’
                  with actual type ‘[Char]’
    • In the second argument of ‘($)’, namely
        ‘concat $ map showContent $ map diffFile diffs’
      In the second argument of ‘($)’, namely
        ‘HTMLContent $ concat $ map showContent $ map diffFile diffs’
      In the ‘entryContent’ field of a record
    |
122 |   baseEntry{ entryContent = Just $ HTMLContent $ concat $ map showContent $ map diffFile diffs
    |                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Network/Gitit/Feed.hs:124:32: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Text.Atom.Feed.URI
        Actual type: [Char]
    • In the first argument of ‘nullEntry’, namely ‘url’
      In the expression: nullEntry url title (formatFeedTime rdt)
      In an equation for ‘baseEntry’:
          baseEntry = nullEntry url title (formatFeedTime rdt)
    |
124 |    where baseEntry = nullEntry url title (formatFeedTime rdt)
    |                                ^^^

src/Network/Gitit/Feed.hs:124:43: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Date
        Actual type: String
    • In the third argument of ‘nullEntry’, namely
        ‘(formatFeedTime rdt)’
      In the expression: nullEntry url title (formatFeedTime rdt)
      In an equation for ‘baseEntry’:
          baseEntry = nullEntry url title (formatFeedTime rdt)
    |
124 |    where baseEntry = nullEntry url title (formatFeedTime rdt)
    |                                           ^^^^^^^^^^^^^^^^^^

src/Network/Gitit/Feed.hs:126:25: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Text.Atom.Feed.URI
        Actual type: [Char]
    • In the first argument of ‘nullLink’, namely ‘url’
      In the expression: (nullLink url)
      In the expression:
        (nullLink url) {linkRel = Just (Left "alternate")}
    |
126 |          ln = (nullLink url) {linkRel = Just (Left "alternate")}
    |                         ^^^

src/Network/Gitit/Feed.hs:126:41: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Maybe
                       (Either Text.Atom.Feed.NCName Text.Atom.Feed.URI)
        Actual type: Maybe (Either [Char] Text.Atom.Feed.URI)
    • In the ‘linkRel’ field of a record
      In the expression:
        (nullLink url) {linkRel = Just (Left "alternate")}
      In an equation for ‘ln’:
          ln = (nullLink url) {linkRel = Just (Left "alternate")}
    |
126 |          ln = (nullLink url) {linkRel = Just (Left "alternate")}
    |                                         ^^^^^^^^^^^^^^^^^^^^^^^

src/Network/Gitit/Feed.hs:127:31: error:
    • Couldn't match expected type ‘Data.Text.Internal.Text’
                  with actual type ‘[Char]’
    • In the second argument of ‘($)’, namely
        ‘(takeWhile ('\n' /=) rd)
           ++ " - " ++ (intercalate ", " $ map show rv)’
      In the expression:
        TextString
          $ (takeWhile ('\n' /=) rd)
              ++ " - " ++ (intercalate ", " $ map show rv)
      In an equation for ‘title’:
          title
            = TextString
                $ (takeWhile ('\n' /=) rd)
                    ++ " - " ++ (intercalate ", " $ map show rv)
    |
127 |          title = TextString $ (takeWhile ('\n' /=) rd) ++ " - " ++ (intercalate ", " $ map show rv)
    |                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Network/Gitit/Feed.hs:152:46: error:
    • Couldn't match type ‘[Char]’ with ‘Data.Text.Internal.Text’
      Expected type: Data.Text.Internal.Text
        Actual type: String
    • In the ‘personName’ field of a record
      In the expression: nullPerson {personName = authorName ra}
      In an equation for ‘authorToPerson’:
          authorToPerson ra = nullPerson {personName = authorName ra}
    |
152 | authorToPerson ra = nullPerson {personName = authorName ra}
    |                                              ^^^^^^^^^^^^^
```
so a bit of refactoring work is required.
