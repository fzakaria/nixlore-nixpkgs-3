From: "NotaseCretagen" <NotaseCretagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wkhtmltopdf build failed on darwin
Date: Sat, 30 Apr 2016 17:35:17 +0000
Message-ID: <11861.c215982683@nixpkgs.nixlore.dev>
In-Reply-To: <11861@nixpkgs.nixlore.dev>
References: <11861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11861#issuecomment-215982683
X-GitHub-Login: NotaseCretagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently fails on nixos on linking too...
```
$ time sudo -i nixos-rebuild switch --fallback
...
g++ -Wl,-O1 -o ../../bin/wkhtmltopdf outputter.o manoutputter.o htmloutputter.o textoutputter.o arghandler.o commondocparts.o commandlineparserbase.o commonarguments.o progressfeedback.o loadsettings.o multipageloader.o tempfile.o converter.o websettings.o reflect.o utilities.o pdfsettings.o pdfconverter.o outline.o tocstylesheet.o imagesettings.o imageconverter.o pdf_c_bindings.o image_c_bindings.o wkhtmltopdf.o pdfarguments.o pdfcommandlineparser.o pdfdocparts.o moc_progressfeedback.o moc_multipageloader_p.o moc_converter_p.o moc_pdfconverter_p.o moc_imageconverter_p.o moc_pdf_c_bindings_p.o moc_image_c_bindings_p.o moc_converter.o moc_multipageloader.o moc_utilities.o moc_pdfconverter.o moc_imageconverter.o qrc_wkhtmltopdf.o    -L/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib -L/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/qt4/plugins/codecs -lqcncodecs -L/tmp/nix-build-qt-mod-4.8.7.drv-0/qt-fe194f9dac0b515757392a18f7fc9527c91d45ab-src/lib -L/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib -lqjpcodecs -lqkrcodecs -lqtwcodecs -lQtWebKit -L/var/empty/X11R6/lib -L/nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib -L/nix/store/cxp4gm9dv32m4xqryc81j14bipd07dh4-fontconfig-2.11.1-lib/lib -L/nix/store/40pvvzrgmq59av93g6sgycpy16d7sqjj-glib-2.48.0/lib -lgio-2.0 -L/nix/store/ab1a2n0fc67glkdmn56y0hssac6x4l3h-gstreamer-0.10.36/lib -L/nix/store/xpj4xkxnwn2sbfy1w3rxm7yl68zxa7qj-libxml2-2.9.3/lib -L/nix/store/2pvfx36hwwhspa00r5rfrh4igklb72sq-gst-plugins-base-0.10.36/lib -lgstapp-0.10 -lgstinterfaces-0.10 -lgstpbutils-0.10 -lgstvideo-0.10 -lgstbase-0.10 -lgstreamer-0.10 -lgobject-2.0 -lgmodule-2.0 -lgthread-2.0 -pthread -lglib-2.0 -lxml2 -lQtSvg -lQtXmlPatterns -lQtGui -ljpeg -lpng -lXrender -lfontconfig -lfreetype -lXext -lX11 -lQtNetwork -lQtCore -lz -lm -ldl -lrt -lpthread 
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtWebKit.a(QtFallbackWebPopup.o): In function `WebCore::QtFallbackWebPopup::populate(QWebSelectData const&)':
(.text._ZN7WebCore18QtFallbackWebPopup8populateERK14QWebSelectData+0x2a): undefined reference to `QStandardItemModel::staticMetaObject'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtWebKit.a(QtFallbackWebPopup.o): In function `WebCore::QtFallbackWebPopup::populate(QWebSelectData const&)':
(.text._ZN7WebCore18QtFallbackWebPopup8populateERK14QWebSelectData+0x131): undefined reference to `QStandardItemModel::item(int, int) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtWebKit.a(QtFallbackWebPopup.o): In function `WebCore::QtFallbackWebPopup::populate(QWebSelectData const&)':
(.text._ZN7WebCore18QtFallbackWebPopup8populateERK14QWebSelectData+0x13b): undefined reference to `QStandardItem::setEnabled(bool)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtWebKit.a(QtFallbackWebPopup.o): In function `WebCore::QtFallbackWebPopup::populate(QWebSelectData const&)':
(.text._ZN7WebCore18QtFallbackWebPopup8populateERK14QWebSelectData+0x1d7): undefined reference to `QStandardItemModel::item(int, int) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtWebKit.a(QtFallbackWebPopup.o): In function `WebCore::QtFallbackWebPopup::populate(QWebSelectData const&)':
(.text._ZN7WebCore18QtFallbackWebPopup8populateERK14QWebSelectData+0x1e3): undefined reference to `QStandardItem::setEnabled(bool)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtWebKit.a(QtFallbackWebPopup.o): In function `WebCore::QtFallbackWebPopup::populate(QWebSelectData const&)':
(.text._ZN7WebCore18QtFallbackWebPopup8populateERK14QWebSelectData+0x1ff): undefined reference to `QStandardItemModel::item(int, int) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtWebKit.a(QtFallbackWebPopup.o): In function `WebCore::QtFallbackWebPopup::populate(QWebSelectData const&)':
(.text._ZN7WebCore18QtFallbackWebPopup8populateERK14QWebSelectData+0x272): undefined reference to `QStandardItemModel::item(int, int) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtWebKit.a(QtFallbackWebPopup.o): In function `WebCore::QtFallbackWebPopup::populate(QWebSelectData const&)':
(.text._ZN7WebCore18QtFallbackWebPopup8populateERK14QWebSelectData+0x2da): undefined reference to `QStandardItemModel::item(int, int) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::insertItem(int, QIcon const&, QString const&, QVariant const&)':
(.text+0x5ffb): undefined reference to `QStandardItemModel::staticMetaObject'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::insertItem(int, QIcon const&, QString const&, QVariant const&)':
(.text+0x602a): undefined reference to `QStandardItem::QStandardItem(QString const&)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::insertItem(int, QIcon const&, QString const&, QVariant const&)':
(.text+0x609b): undefined reference to `QStandardItemModel::insertRow(int, QList<QStandardItem*> const&)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::insertSeparator(int)':
(.text+0x6d3d): undefined reference to `QStandardItemModel::staticMetaObject'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::insertSeparator(int)':
(.text+0x6d59): undefined reference to `QStandardItemModel::itemFromIndex(QModelIndex const&) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::insertSeparator(int)':
(.text+0x6d70): undefined reference to `QStandardItem::flags() const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::insertSeparator(int)':
(.text+0x6d85): undefined reference to `QStandardItem::setFlags(QFlags<Qt::ItemFlag>)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::insertItems(int, QStringList const&)':
(.text+0x6e92): undefined reference to `QStandardItemModel::staticMetaObject'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::insertItems(int, QStringList const&)':
(.text+0x6eba): undefined reference to `QStandardItemModel::invisibleRootItem() const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::insertItems(int, QStringList const&)':
(.text+0x6f04): undefined reference to `QStandardItem::QStandardItem(QString const&)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::insertItems(int, QStringList const&)':
(.text+0x6f34): undefined reference to `QStandardItem::insertRows(int, QList<QStandardItem*> const&)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBoxPrivate::init()':
(.text+0x7b33): undefined reference to `QStandardItemModel::QStandardItemModel(int, int, QObject*)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qcombobox.o): In function `QComboBox::model() const':
(.text+0x7ccb): undefined reference to `QStandardItemModel::QStandardItemModel(int, int, QObject*)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qfiledialog.o): In function `QFileDialogComboBox::showPopup()':
(.text+0x10f6a): undefined reference to `QStandardItemModel::staticMetaObject'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qfiledialog.o): In function `QFileDialogComboBox::showPopup()':
(.text+0x10fbc): undefined reference to `QStandardItemModel::item(int, int) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qfiledialog.o): In function `QFileDialogComboBox::showPopup()':
(.text+0x10fc7): undefined reference to `QStandardItem::setFlags(QFlags<Qt::ItemFlag>)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qsidebar.o): In function `QUrlModel::QUrlModel(QObject*)':
(.text+0x155): undefined reference to `QStandardItemModel::QStandardItemModel(QObject*)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qsidebar.o): In function `QUrlModel::setFileSystemModel(QFileSystemModel*)':
(.text+0x25a): undefined reference to `QStandardItemModel::clear()'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qsidebar.o): In function `QUrlModel::flags(QModelIndex const&) const':
(.text+0x192f): undefined reference to `QStandardItemModel::flags(QModelIndex const&) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qsidebar.o): In function `QUrlModel::setData(QModelIndex const&, QVariant const&, int)':
(.text+0x1a07): undefined reference to `QStandardItemModel::setData(QModelIndex const&, QVariant const&, int)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qsidebar.o): In function `QUrlModel::setData(QModelIndex const&, QVariant const&, int)':
(.text+0x1adf): undefined reference to `QStandardItemModel::setData(QModelIndex const&, QVariant const&, int)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qsidebar.o): In function `QUrlModel::setData(QModelIndex const&, QVariant const&, int)':
(.text+0x1b75): undefined reference to `QStandardItemModel::setData(QModelIndex const&, QVariant const&, int)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qsidebar.o): In function `QUrlModel::setData(QModelIndex const&, QVariant const&, int)':
(.text+0x1bd1): undefined reference to `QStandardItemModel::setData(QModelIndex const&, QVariant const&, int)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qsidebar.o): In function `QUrlModel::setData(QModelIndex const&, QVariant const&, int)':
(.text+0x1bff): undefined reference to `QStandardItemModel::setData(QModelIndex const&, QVariant const&, int)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(qsidebar.o):(.text+0x1c89): more undefined references to `QStandardItemModel::setData(QModelIndex const&, QVariant const&, int)' follow
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o): In function `QUrlModel::qt_metacall(QMetaObject::Call, int, void**)':
(.text+0x181): undefined reference to `QStandardItemModel::qt_metacall(QMetaObject::Call, int, void**)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o): In function `QUrlModel::qt_metacast(char const*)':
(.text+0x157): undefined reference to `QStandardItemModel::qt_metacast(char const*)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o): In function `QUrlModel::~QUrlModel()':
(.text._ZN9QUrlModelD2Ev[_ZN9QUrlModelD5Ev]+0xb0): undefined reference to `QStandardItemModel::~QStandardItemModel()'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o): In function `QUrlModel::~QUrlModel()':
(.text._ZN9QUrlModelD2Ev[_ZN9QUrlModelD5Ev]+0x4a): undefined reference to `QStandardItemModel::~QStandardItemModel()'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o): In function `QUrlModel::~QUrlModel()':
(.text._ZN9QUrlModelD0Ev[_ZN9QUrlModelD5Ev]+0x40): undefined reference to `QStandardItemModel::~QStandardItemModel()'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o): In function `QUrlModel::~QUrlModel()':
(.text._ZN9QUrlModelD0Ev[_ZN9QUrlModelD5Ev]+0xc0): undefined reference to `QStandardItemModel::~QStandardItemModel()'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTI9QUrlModel[_ZTI9QUrlModel]+0x10): undefined reference to `typeinfo for QStandardItemModel'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0x70): undefined reference to `QStandardItemModel::index(int, int, QModelIndex const&) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0x78): undefined reference to `QStandardItemModel::parent(QModelIndex const&) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0x80): undefined reference to `QStandardItemModel::rowCount(QModelIndex const&) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0x88): undefined reference to `QStandardItemModel::columnCount(QModelIndex const&) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0x90): undefined reference to `QStandardItemModel::hasChildren(QModelIndex const&) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0x98): undefined reference to `QStandardItemModel::data(QModelIndex const&, int) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0xa8): undefined reference to `QStandardItemModel::headerData(int, Qt::Orientation, int) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0xb0): undefined reference to `QStandardItemModel::setHeaderData(int, Qt::Orientation, QVariant const&, int)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0xb8): undefined reference to `QStandardItemModel::itemData(QModelIndex const&) const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0xc0): undefined reference to `QStandardItemModel::setItemData(QModelIndex const&, QMap<int, QVariant> const&)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0xe0): undefined reference to `QStandardItemModel::supportedDropActions() const'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0xe8): undefined reference to `QStandardItemModel::insertRows(int, int, QModelIndex const&)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0xf0): undefined reference to `QStandardItemModel::insertColumns(int, int, QModelIndex const&)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0xf8): undefined reference to `QStandardItemModel::removeRows(int, int, QModelIndex const&)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0x100): undefined reference to `QStandardItemModel::removeColumns(int, int, QModelIndex const&)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro._ZTV9QUrlModel[_ZTV9QUrlModel]+0x120): undefined reference to `QStandardItemModel::sort(int, Qt::SortOrder)'
/nix/store/apjh34x9pgw03920r24szbcl2x8xjvna-qt-mod-4.8.7/lib/libQtGui.a(moc_qsidebar_p.o):(.data.rel.ro+0x20): undefined reference to `QStandardItemModel::staticMetaObject'
collect2: error: ld returned 1 exit status
Makefile:185: recipe for target '../../bin/wkhtmltopdf' failed
make[1]: *** [../../bin/wkhtmltopdf] Error 1
make[1]: Leaving directory '/tmp/nix-build-wkhtmltopdf-0.12.3.2.drv-0/wkhtmltopdf-0.12.3.2-src/src/pdf'
Makefile:77: recipe for target 'sub-src-pdf-make_default-ordered' failed
make: *** [sub-src-pdf-make_default-ordered] Error 2
builder for ‘/nix/store/8d866ihapk5k1r7jmm3n7y9bpfrqw2hz-wkhtmltopdf-0.12.3.2.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/1rl7d6mxys23xfz444nb4j97yhdixyv6-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/vs23v7rmz1qgy9x61vvqqp7nf9p0njm1-nixos-system-vbox1-16.09.git.7e32b83.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/vs23v7rmz1qgy9x61vvqqp7nf9p0njm1-nixos-system-vbox1-16.09.git.7e32b83.drv’ failed

real    34m56.120s
user    0m5.600s
sys 0m3.367s

$ nixos-version
16.09.git.32b7b00M (Flounder)

$ nix-env --version
nix-env (Nix) 1.11.2

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.git.7e32b83"
```
Attempted to build latest commit: d2dcbd3c00cc55e71a7b816db51cb76dbd9ca16f
