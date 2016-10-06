From: "Meyermagic" <Meyermagic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tomahawk Segmentation Fault on start
Date: Thu, 06 Oct 2016 04:09:10 +0000
Message-ID: <19238.c251862580@nixpkgs.nixlore.dev>
In-Reply-To: <19238@nixpkgs.nixlore.dev>
References: <19238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19238#issuecomment-251862580
X-GitHub-Login: Meyermagic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue persists even with a clean `~/.local/share/Tomahawk`

```
$ tomahawk --verbose
Translation: Tomahawk: Using system locale: "en_US" 
Translation: Qt: Using default locale, system locale one not found: "en_US" 
TomahawkApp thread: QThread(0x2657fb0) 
21:07:16 [0]: Starting Tomahawk... 
21:07:16 [8]: Trying to add font resource: "Roboto-Bold.ttf" 
21:07:16 [8]: Added font: 0 "Roboto" 
21:07:16 [8]: Trying to add font resource: "Roboto-Medium.ttf" 
21:07:16 [8]: Added font: 1 "Roboto" 
21:07:16 [8]: Trying to add font resource: "Roboto-Regular.ttf" 
21:07:16 [8]: Added font: 2 "Roboto" 
21:07:16 [8]: Trying to add font resource: "Roboto-Thin.ttf" 
21:07:16 [8]: Added font: 3 "Roboto" 
21:07:16 [1]: Default font: -1 9 "Roboto" 14 
21:07:16 [0]: void TomahawkUtils::setHeadless(bool) headless is false 
21:07:16 [8]: virtual void ACLRegistryImpl::load() 
21:07:16 [8]: creating initial gui thread ( QThread(0x2657fb0) ) nam 
21:07:16 [1]: Setting NAM: QNetworkAccessManager(0x28cac20) 
21:07:16 [1]: Init AudioEngine 
21:07:17 [1]: void AudioEngine::setVolume(int) 75 
21:07:17 [1]: Tomahawk::Pipeline::Pipeline(QObject*) Using 12 threads 
21:07:17 [1]: Init Database. 
21:07:17 [5]: Using database: "/home/meyer/.local/share/Tomahawk/tomahawk.db" 
21:07:17 [0]: Create tables... old version is 0 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS oplog (    id INTEGER PRIMARY KEY AUTOINCREMENT,    source INTEGER REFERENCES source(id) ON DELETE CASCADE ON UPDATE CASCADE,     guid TEXT NOT NULL,    command TEXT NOT NULL,    singleton BOOLEAN NOT NULL,    compressed BOOLEAN NOT NULL,    json TEXT NOT NULL)" 
21:07:17 [0]: Executing: "CREATE UNIQUE INDEX oplog_guid ON oplog(guid)" 
21:07:17 [0]: Executing: "CREATE INDEX oplog_source ON oplog(source)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS artist (    id INTEGER PRIMARY KEY AUTOINCREMENT,    name TEXT NOT NULL,    sortname TEXT NOT NULL)" 
21:07:17 [0]: Executing: "CREATE UNIQUE INDEX artist_sortname ON artist(sortname)" 
21:07:17 [0]: Executing: "CREATE INDEX artist_name ON artist(name)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS track (    id INTEGER PRIMARY KEY AUTOINCREMENT,    artist INTEGER NOT NULL REFERENCES artist(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    name TEXT NOT NULL,    sortname TEXT NOT NULL)" 
21:07:17 [0]: Executing: "CREATE UNIQUE INDEX track_artist_sortname ON track(artist,sortname)" 
21:07:17 [0]: Executing: "CREATE INDEX track_name ON track(name)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS album (    id INTEGER PRIMARY KEY AUTOINCREMENT,    artist INTEGER NOT NULL REFERENCES artist(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    name TEXT NOT NULL,    sortname TEXT NOT NULL)" 
21:07:17 [0]: Executing: "CREATE UNIQUE INDEX album_artist_sortname ON album(artist,sortname)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS source (    id INTEGER PRIMARY KEY AUTOINCREMENT,    name TEXT NOT NULL,    friendlyname TEXT,    lastop TEXT NOT NULL DEFAULT "",           isonline BOOLEAN NOT NULL DEFAULT false)" 
21:07:17 [0]: Executing: "CREATE UNIQUE INDEX source_name ON source(name)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS playlist (    guid TEXT PRIMARY KEY,    source INTEGER REFERENCES source(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,     shared BOOLEAN DEFAULT false,    title TEXT,    info TEXT,    creator TEXT,    lastmodified INTEGER NOT NULL DEFAULT 0,    currentrevision TEXT REFERENCES playlist_revision(guid) DEFERRABLE INITIALLY DEFERRED,    dynplaylist BOOLEAN DEFAULT false,    createdOn INTEGER NOT NULL DEFAULT 0)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS playlist_item (    guid TEXT PRIMARY KEY,    playlist TEXT NOT NULL REFERENCES playlist(guid) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    trackname  TEXT NOT NULL,    artistname TEXT NOT NULL,    albumname  TEXT,    annotation TEXT,    duration INTEGER,           addedon INTEGER NOT NULL DEFAULT 0,       addedby INTEGER REFERENCES source(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,     result_hint TEXT        )" 
21:07:17 [0]: Executing: "CREATE INDEX playlist_item_playlist ON playlist_item(playlist)" 
21:07:17 [0]: Executing: "CREATE INDEX playlist_item_trackname ON playlist_item(trackname)" 
21:07:17 [0]: Executing: "CREATE INDEX playlist_item_artistname ON playlist_item(artistname)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS playlist_revision (    guid TEXT PRIMARY KEY,    playlist TEXT NOT NULL REFERENCES playlist(guid) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    entries TEXT,     author INTEGER REFERENCES source(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    timestamp INTEGER NOT NULL DEFAULT 0,    previous_revision TEXT REFERENCES playlist_revision(guid) DEFERRABLE INITIALLY DEFERRED)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS dynamic_playlist (    guid TEXT NOT NULL REFERENCES playlist(guid) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    pltype TEXT,     plmode INTEGER,     autoload BOOLEAN DEFAULT true )" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS dynamic_playlist_controls (    id TEXT PRIMARY KEY,    playlist TEXT NOT NULL REFERENCES playlist(guid) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    selectedType TEXT,    match TEXT,    input TEXT)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS dynamic_playlist_revision (    guid TEXT PRIMARY KEY NOT NULL REFERENCES playlist_revision(guid) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    controls TEXT,     plmode INTEGER,    pltype TEXT)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS file (    id INTEGER PRIMARY KEY AUTOINCREMENT,    source INTEGER REFERENCES source(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    url TEXT NOT NULL,                       size INTEGER NOT NULL,                   mtime INTEGER NOT NULL,                  md5 TEXT,                                mimetype TEXT,                           duration INTEGER NOT NULL DEFAULT 0,     bitrate INTEGER NOT NULL DEFAULT 0   )" 
21:07:17 [0]: Executing: "CREATE UNIQUE INDEX file_url_src_uniq ON file(source, url)" 
21:07:17 [0]: Executing: "CREATE INDEX file_source ON file(source)" 
21:07:17 [0]: Executing: "CREATE INDEX file_mtime ON file(mtime)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS dirs_scanned (    name TEXT PRIMARY KEY,    mtime INTEGER NOT NULL)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS file_join (    file INTEGER PRIMARY KEY REFERENCES file(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    artist INTEGER NOT NULL REFERENCES artist(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    track INTEGER NOT NULL REFERENCES track(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    album INTEGER REFERENCES album(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    albumpos INTEGER,    composer INTEGER REFERENCES artist(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    discnumber INTEGER)" 
21:07:17 [0]: Executing: "CREATE INDEX file_join_track  ON file_join(track)" 
21:07:17 [0]: Executing: "CREATE INDEX file_join_artist ON file_join(artist)" 
21:07:17 [0]: Executing: "CREATE INDEX file_join_album  ON file_join(album)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS track_tags (    id INTEGER PRIMARY KEY,       source INTEGER REFERENCES source(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    tag TEXT NOT NULL,            ns TEXT,                      weight float DEFAULT 1.0  )" 
21:07:17 [0]: Executing: "CREATE INDEX track_tags_tag ON track_tags(tag)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS album_tags (    id INTEGER PRIMARY KEY,       source INTEGER REFERENCES source(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    tag TEXT NOT NULL,            ns TEXT,                      weight float DEFAULT 1.0  )" 
21:07:17 [0]: Executing: "CREATE INDEX album_tags_tag ON album_tags(tag)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS artist_tags (    id INTEGER PRIMARY KEY,       source INTEGER REFERENCES source(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    tag TEXT NOT NULL,            ns TEXT,                      weight float DEFAULT 1.0  )" 
21:07:17 [0]: Executing: "CREATE INDEX artist_tags_tag ON artist_tags(tag)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS track_attributes (    id INTEGER REFERENCES track(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,       k TEXT NOT NULL,    v TEXT NOT NULL)" 
21:07:17 [0]: Executing: "CREATE INDEX track_attrib_id ON track_attributes(id)" 
21:07:17 [0]: Executing: "CREATE INDEX track_attrib_k  ON track_attributes(k)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS collection_attributes (    id INTEGER REFERENCES source(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,     k TEXT NOT NULL,    v TEXT NOT NULL)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS social_attributes (    id INTEGER REFERENCES track(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,       source INTEGER REFERENCES source(id) ON DELETE CASCADE ON UPDATE CASCADE,     k TEXT NOT NULL,    v TEXT NOT NULL,    timestamp INTEGER NOT NULL DEFAULT 0)" 
21:07:17 [0]: Executing: "CREATE INDEX social_attrib_id        ON social_attributes(id)" 
21:07:17 [0]: Executing: "CREATE INDEX social_attrib_source    ON social_attributes(source)" 
21:07:17 [0]: Executing: "CREATE INDEX social_attrib_k         ON social_attributes(k)" 
21:07:17 [0]: Executing: "CREATE INDEX social_attrib_timestamp ON social_attributes(timestamp)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS playback_log (    id INTEGER PRIMARY KEY AUTOINCREMENT,    source INTEGER REFERENCES source(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    track INTEGER REFERENCES track(id) ON DELETE CASCADE ON UPDATE CASCADE DEFERRABLE INITIALLY DEFERRED,    playtime INTEGER NOT NULL,                  secs_played INTEGER NOT NULL)" 
21:07:17 [0]: Executing: "CREATE INDEX playback_log_source ON playback_log(source)" 
21:07:17 [0]: Executing: "CREATE INDEX playback_log_track ON playback_log(track)" 
21:07:17 [0]: Executing: "CREATE INDEX playback_log_playtime ON playback_log(playtime)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS http_client_auth (    token TEXT NOT NULL PRIMARY KEY,    website TEXT NOT NULL,    name TEXT NOT NULL,    ua TEXT,    mtime INTEGER,    permissions TEXT NOT NULL)" 
21:07:17 [0]: Executing: "CREATE TABLE IF NOT EXISTS settings (    k TEXT NOT NULL PRIMARY KEY,    v TEXT NOT NULL DEFAULT '')" 
21:07:17 [0]: Executing: "INSERT INTO settings(k,v) VALUES('schema_version', '31')" 
21:07:17 [8]: Opened database: 32 
21:07:17 [0]: Database ID: "9171eb64-47f3-4913-867a-7e1b2ff88a6d" 
21:07:17 [8]: Tweaked db pragmas: 45 
21:07:17 [1]: Opening Lucene directory: "/home/meyer/.local/share/Tomahawk/tomahawk.lucene" 
Segmentation fault
```
